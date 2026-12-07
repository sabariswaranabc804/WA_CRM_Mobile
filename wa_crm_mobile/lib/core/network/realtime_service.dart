import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/core/storage/token_storage_provider.dart';

/// Represents an event payload received over the Server-Sent Events (SSE) stream.
class RealtimeEvent {
  final String event;
  final Map<String, dynamic> data;

  const RealtimeEvent({
    required this.event,
    required this.data,
  });

  /// Extracts conversation ID regardless of whether it's top-level or nested.
  String? get conversationId {
    final direct = data['conversation_id'] ?? data['conversationId'];
    if (direct != null && direct.toString().trim().isNotEmpty) {
      return direct.toString().trim();
    }
    final msg = data['message'];
    if (msg is Map && msg['conversation_id'] != null) {
      return msg['conversation_id'].toString().trim();
    }
    final conv = data['conversation'];
    if (conv is Map && conv['id'] != null) {
      return conv['id'].toString().trim();
    }
    return null;
  }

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
  bool _isConnecting = false;
  bool _hasConnectedBefore = false;

  final _eventController = StreamController<RealtimeEvent>.broadcast();
  Stream<RealtimeEvent> get eventStream => _eventController.stream;

  int _backoffSeconds = 3;
  static const int _maxBackoffSeconds = 60;

  RealtimeService(this._ref);

  bool get isConnected => _subscription != null;

  void start() {
    _disposed = false;
    if (_isConnecting || _subscription != null) return;
    _connect();
  }

  void ensureConnected() {
    if (_disposed) _disposed = false;
    if (!_isConnecting && _subscription == null) {
      _connect();
    }
  }

  Future<void> _connect() async {
    if (_disposed || _isConnecting) return;
    _isConnecting = true;

    final tokenStorage = _ref.read(tokenStorageProvider);
    final token = await tokenStorage.getAccessToken();
    if (_disposed) {
      _isConnecting = false;
      return;
    }

    if (token == null || token.isEmpty) {
      _isConnecting = false;
      developer.log(
        'RealtimeService: No token available. Postponing connection.',
        name: 'REALTIME',
      );
      return;
    }

    try {
      _client?.close(force: true);
      _client = HttpClient();

      final uri =
          Uri.parse('${ApiEndpoints.baseUrl}${ApiEndpoints.realtimeStream}');
      final request = await _client!.getUrl(uri);
      if (_disposed) {
        _client?.close(force: true);
        _client = null;
        _isConnecting = false;
        return;
      }
      request.headers.set('Authorization', 'Bearer $token');
      request.headers.set('Accept', 'text/event-stream');
      request.headers.set('Cache-Control', 'no-cache');

      final response = await request.close();
      if (_disposed) {
        _client?.close(force: true);
        _client = null;
        _isConnecting = false;
        return;
      }

      if (response.statusCode == 401) {
        _client?.close(force: true);
        _client = null;
        _isConnecting = false;
        developer.log(
          'RealtimeService: SSE returned 401; attempting token refresh.',
          name: 'REALTIME',
        );
        final refreshed =
            await _ref.read(apiClientProvider).refreshAccessToken();
        if (refreshed && !_disposed) {
          _backoffSeconds = 3;
          _reconnectTimer?.cancel();
          _reconnectTimer = Timer(
            const Duration(milliseconds: 250),
            () => _connect(),
          );
        } else if (!_disposed) {
          _scheduleReconnect();
        }
        return;
      }

      if (response.statusCode != 200) {
        _isConnecting = false;
        developer.log(
          'RealtimeService: SSE connection failed with HTTP ${response.statusCode}',
          name: 'REALTIME',
        );
        _scheduleReconnect();
        return;
      }

      developer.log('RealtimeService: Connected to SSE stream.', name: 'REALTIME');
      _backoffSeconds = 3;
      _isConnecting = false;

      if (_hasConnectedBefore && !_eventController.isClosed) {
        _eventController.add(
          const RealtimeEvent(event: 'realtime.reconnected', data: {}),
        );
      }
      _hasConnectedBefore = true;

      String currentEvent = 'message';
      final buffer = StringBuffer();

      _subscription = response
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .listen(
        (line) {
          final trimmed = line.trim();
          if (trimmed.isEmpty) {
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
            if (buffer.isNotEmpty) buffer.write('\n');
            buffer.write(dataPart);
          }
        },
        onError: (e) {
          developer.log('RealtimeService stream error: $e', name: 'REALTIME');
          _subscription = null;
          _scheduleReconnect();
        },
        onDone: () {
          developer.log(
            'RealtimeService stream closed by server',
            name: 'REALTIME',
          );
          _subscription = null;
          _scheduleReconnect();
        },
        cancelOnError: true,
      );
    } catch (e) {
      _isConnecting = false;
      developer.log('RealtimeService connection error: $e', name: 'REALTIME');
      _scheduleReconnect();
    }
  }

  void _processRawEvent(String eventName, String dataString) {
    try {
      if (eventName == 'ping' ||
          dataString == 'ping' ||
          dataString == 'pong' ||
          dataString.isEmpty) {
        return;
      }

      final decoded = jsonDecode(dataString);
      if (decoded is Map) {
        final map = Map<String, dynamic>.from(decoded);
        final eventType = map['type']?.toString() ?? eventName;
        final rawData = map['data'];
        final eventData =
            rawData is Map ? Map<String, dynamic>.from(rawData) : map;

        if (!_eventController.isClosed) {
          _eventController.add(
            RealtimeEvent(
              event: eventType,
              data: eventData,
            ),
          );
        }
      }
    } catch (e) {
      developer.log(
        'Failed to parse SSE payload: $dataString ($e)',
        name: 'REALTIME',
      );
    }
  }

  void _scheduleReconnect() {
    if (_disposed) return;
    _subscription?.cancel();
    _subscription = null;

    _reconnectTimer?.cancel();
    developer.log(
      'RealtimeService: Reconnecting in $_backoffSeconds seconds...',
      name: 'REALTIME',
    );
    _reconnectTimer = Timer(Duration(seconds: _backoffSeconds), () {
      _backoffSeconds = (_backoffSeconds * 2).clamp(3, _maxBackoffSeconds);
      _connect();
    });
  }

  void disconnect() {
    _disposed = true;
    _isConnecting = false;
    _hasConnectedBefore = false;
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
