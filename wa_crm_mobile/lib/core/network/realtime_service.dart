import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/storage/token_storage_provider.dart';

/// Represents an event payload received over the Server-Sent Events (SSE) stream.
class RealtimeEvent {
  final String event;
  final Map<String, dynamic> data;

  const RealtimeEvent({
    required this.event,
    required this.data,
  });

  @override
  String toString() => 'RealtimeEvent(event: $event, data: $data)';
}

/// Manages the persistent real-time SSE connection with exponential backoff.
class RealtimeService {
  final Ref _ref;
  HttpClient? _client;
  StreamSubscription<String>? _subscription;
  Timer? _reconnectTimer;
  bool _disposed = false;

  final _eventController = StreamController<RealtimeEvent>.broadcast();
  Stream<RealtimeEvent> get eventStream => _eventController.stream;

  int _backoffSeconds = 3;
  static const int _maxBackoffSeconds = 60;

  RealtimeService(this._ref);

  void start() {
    _disposed = false;
    _connect();
  }

  Future<void> _connect() async {
    if (_disposed) return;

    final tokenStorage = _ref.read(tokenStorageProvider);
    final token = await tokenStorage.getAccessToken();

    if (token == null || token.isEmpty) {
      developer.log('RealtimeService: No token available. Postponing connection.', name: 'REALTIME');
      return;
    }

    try {
      _client?.close(force: true);
      _client = HttpClient();

      final uri = Uri.parse('${ApiEndpoints.baseUrl}${ApiEndpoints.realtimeStream}');
      final request = await _client!.getUrl(uri);
      request.headers.set('Authorization', 'Bearer $token');
      request.headers.set('Accept', 'text/event-stream');
      request.headers.set('Cache-Control', 'no-cache');

      final response = await request.close();

      if (response.statusCode != 200) {
        developer.log('RealtimeService: SSE connection failed with HTTP ${response.statusCode}', name: 'REALTIME');
        _scheduleReconnect();
        return;
      }

      developer.log('RealtimeService: Connected to SSE stream.', name: 'REALTIME');
      // Reset backoff upon successful connection
      _backoffSeconds = 3;

      String currentEvent = 'message';
      final buffer = StringBuffer();

      _subscription = response
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .listen(
        (line) {
          final trimmed = line.trim();
          if (trimmed.isEmpty) {
            // Empty line marks end of event
            if (buffer.isNotEmpty) {
              _processRawEvent(currentEvent, buffer.toString());
              buffer.clear();
              currentEvent = 'message';
            }
            return;
          }

          if (trimmed.startsWith('event:')) {
            currentEvent = trimmed.substring(6).trim();
          } else if (trimmed.startsWith('data:')) {
            final dataPart = trimmed.substring(5).trim();
            buffer.write(dataPart);
          }
        },
        onError: (e) {
          developer.log('RealtimeService stream error: $e', name: 'REALTIME');
          _scheduleReconnect();
        },
        onDone: () {
          developer.log('RealtimeService stream closed by server', name: 'REALTIME');
          _scheduleReconnect();
        },
        cancelOnError: true,
      );
    } catch (e) {
      developer.log('RealtimeService connection error: $e', name: 'REALTIME');
      _scheduleReconnect();
    }
  }

  void _processRawEvent(String eventName, String dataString) {
    try {
      if (eventName == 'ping' || dataString == 'ping' || dataString == 'pong') {
        return;
      }

      final decoded = jsonDecode(dataString);
      if (decoded is Map<String, dynamic>) {
        final eventType = decoded['type'] as String? ?? eventName;
        final eventData = decoded['data'] is Map<String, dynamic>
            ? decoded['data'] as Map<String, dynamic>
            : decoded;

        _eventController.add(RealtimeEvent(
          event: eventType,
          data: eventData,
        ));
      }
    } catch (e) {
      developer.log('Failed to parse SSE payload: $dataString ($e)', name: 'REALTIME');
    }
  }

  void _scheduleReconnect() {
    if (_disposed) return;
    _subscription?.cancel();
    _subscription = null;

    _reconnectTimer?.cancel();
    developer.log('RealtimeService: Reconnecting in $_backoffSeconds seconds...', name: 'REALTIME');
    _reconnectTimer = Timer(Duration(seconds: _backoffSeconds), () {
      _backoffSeconds = (_backoffSeconds * 2).clamp(3, _maxBackoffSeconds);
      _connect();
    });
  }

  void disconnect() {
    _disposed = true;
    _reconnectTimer?.cancel();
    _subscription?.cancel();
    _client?.close(force: true);
    _subscription = null;
    _client = null;
  }

  void dispose() {
    disconnect();
    _eventController.close();
  }
}

final realtimeServiceProvider = Provider<RealtimeService>((ref) {
  final service = RealtimeService(ref);
  ref.onDispose(() => service.dispose());
  return service;
});

final realtimeEventsProvider = StreamProvider<RealtimeEvent>((ref) {
  final service = ref.watch(realtimeServiceProvider);
  return service.eventStream;
});
