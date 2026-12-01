import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';

class MediaCacheEntry {
  final Uint8List? bytes;
  final String? localFilePath;
  final int? fileSize;
  final String? fileName;
  final String? mimeType;
  final bool isLoading;
  final bool isExpired;
  final String? error;

  const MediaCacheEntry({
    this.bytes,
    this.localFilePath,
    this.fileSize,
    this.fileName,
    this.mimeType,
    this.isLoading = false,
    this.isExpired = false,
    this.error,
  });

  bool get hasBytes => bytes != null && bytes!.isNotEmpty;

  MediaCacheEntry copyWith({
    Uint8List? bytes,
    String? localFilePath,
    int? fileSize,
    String? fileName,
    String? mimeType,
    bool? isLoading,
    bool? isExpired,
    String? error,
  }) {
    return MediaCacheEntry(
      bytes: bytes ?? this.bytes,
      localFilePath: localFilePath ?? this.localFilePath,
      fileSize: fileSize ?? this.fileSize,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      isLoading: isLoading ?? this.isLoading,
      isExpired: isExpired ?? this.isExpired,
      error: error,
    );
  }
}

/// In-memory + temp-file cache for message media and external template headers.
class MediaCacheNotifier extends Notifier<Map<String, MediaCacheEntry>> {
  final Map<String, Future<MediaCacheEntry>> _inFlight = {};
  final Dio _externalDio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  @override
  Map<String, MediaCacheEntry> build() => {};

  /// Downloads via authenticated `GET /conversations/messages/:id/media`.
  /// Falls back to [fallbackUrls] only on non-expired failures.
  Future<MediaCacheEntry> fetchMedia(
    String messageId, {
    List<String> fallbackUrls = const [],
    bool forceRetry = false,
  }) {
    if (messageId.isEmpty) {
      return Future.value(const MediaCacheEntry(error: 'Invalid message ID'));
    }

    final existing = state[messageId];
    if (!forceRetry &&
        existing != null &&
        (existing.hasBytes || existing.isExpired)) {
      return Future.value(existing);
    }

    if (!forceRetry && _inFlight.containsKey(messageId)) {
      return _inFlight[messageId]!;
    }

    final future = _downloadMessageMedia(
      messageId,
      fallbackUrls: fallbackUrls,
    ).whenComplete(() => _inFlight.remove(messageId));

    _inFlight[messageId] = future;
    return future;
  }

  /// Downloads an external image/media URL (such as template headers) via Dio
  /// without throwing uncaught Flutter image resource service exceptions.
  Future<MediaCacheEntry> fetchExternalMedia(
    String cacheKey,
    List<String> candidateUrls, {
    bool forceRetry = false,
  }) {
    if (candidateUrls.isEmpty) {
      return Future.value(const MediaCacheEntry(error: 'No media URL'));
    }

    final existing = state[cacheKey];
    if (!forceRetry && existing != null && existing.hasBytes) {
      return Future.value(existing);
    }

    if (!forceRetry && _inFlight.containsKey(cacheKey)) {
      return _inFlight[cacheKey]!;
    }

    final future = _downloadFromCandidates(
      cacheKey,
      candidateUrls,
    ).whenComplete(() => _inFlight.remove(cacheKey));

    _inFlight[cacheKey] = future;
    return future;
  }

  /// Fetches metadata (`file_size`, `mime_type`, `file_name`, `available`)
  /// from `GET /conversations/messages/:id/media/info`.
  Future<void> fetchMediaInfo(String messageId) async {
    if (messageId.isEmpty) return;
    final existing = state[messageId];
    if (existing != null &&
        (existing.fileSize != null || existing.isExpired)) {
      return;
    }

    try {
      final apiClient = ref.read(apiClientProvider);
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.messageMediaInfo(messageId),
      );
      if (response is Map) {
        final data = response['data'] is Map
            ? Map<String, dynamic>.from(response['data'] as Map)
            : Map<String, dynamic>.from(response);

        final available = data['available'] != false;
        final size = int.tryParse(data['file_size']?.toString() ?? '');
        final name = data['file_name']?.toString();
        final mime = data['mime_type']?.toString();

        final prev = state[messageId] ?? const MediaCacheEntry();
        state = {
          ...state,
          messageId: prev.copyWith(
            fileSize: size,
            fileName: name,
            mimeType: mime,
            isExpired: !available || prev.isExpired,
            error: !available ? 'Media expired' : prev.error,
          ),
        };
      }
    } catch (_) {
      // Non-fatal if /media/info isn't available for this message type.
    }
  }

  /// Ensures bytes are downloaded and written to a temporary local file for
  /// `OpenFilex.open()` or `DeviceFileSource()`.
  Future<String?> ensureLocalFile(
    String messageId, {
    required String fileName,
    List<String> fallbackUrls = const [],
  }) async {
    var entry = state[messageId];
    if (entry?.localFilePath != null &&
        File(entry!.localFilePath!).existsSync()) {
      return entry.localFilePath;
    }

    if (entry == null || !entry.hasBytes) {
      entry = await fetchMedia(messageId, fallbackUrls: fallbackUrls);
    }
    if (!entry.hasBytes) return null;

    final dir = await getTemporaryDirectory();
    final safeName = fileName.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
    final file = File('${dir.path}${Platform.pathSeparator}wa_${messageId}_$safeName');
    await file.writeAsBytes(entry.bytes!, flush: true);

    final latest = state[messageId] ?? entry;
    state = {
      ...state,
      messageId: latest.copyWith(localFilePath: file.path),
    };
    return file.path;
  }

  Future<MediaCacheEntry> _downloadMessageMedia(
    String messageId, {
    List<String> fallbackUrls = const [],
  }) async {
    final prev = state[messageId] ?? const MediaCacheEntry();
    state = {
      ...state,
      messageId: prev.copyWith(isLoading: true, error: null),
    };

    try {
      final apiClient = ref.read(apiClientProvider);
      final response = await apiClient.dio.get<List<int>>(
        ApiEndpoints.messageMedia(messageId),
        options: Options(responseType: ResponseType.bytes),
      );

      final raw = response.data;
      if (raw != null && raw.isNotEmpty) {
        final contentType =
            response.headers.value('content-type')?.toLowerCase() ?? '';
        if (!contentType.contains('application/json') &&
            !contentType.contains('text/html')) {
          final updated = prev.copyWith(
            bytes: Uint8List.fromList(raw),
            isLoading: false,
            isExpired: false,
            error: null,
          );
          state = {...state, messageId: updated};
          return updated;
        }
      }
    } on DioException catch (e) {
      final apiErr = ApiException.fromDio(e);
      final expired = apiErr.code == 'MEDIA_EXPIRED' || apiErr.statusCode == 410;
      if (expired) {
        final expiredEntry = prev.copyWith(
          isLoading: false,
          isExpired: true,
          error: 'Media expired',
        );
        state = {...state, messageId: expiredEntry};
        return expiredEntry;
      }
    } catch (_) {}

    // Try fallback direct URLs if authenticated media endpoint did not succeed.
    if (fallbackUrls.isNotEmpty) {
      return _downloadFromCandidates(messageId, fallbackUrls);
    }

    final failEntry = prev.copyWith(
      isLoading: false,
      error: 'Unable to load media',
    );
    state = {...state, messageId: failEntry};
    return failEntry;
  }

  Future<MediaCacheEntry> _downloadFromCandidates(
    String cacheKey,
    List<String> candidateUrls,
  ) async {
    final prev = state[cacheKey] ?? const MediaCacheEntry();
    state = {
      ...state,
      cacheKey: prev.copyWith(isLoading: true, error: null),
    };

    String? lastError;
    for (final url in candidateUrls) {
      if (url.trim().isEmpty) continue;
      try {
        final response = await _externalDio.get<List<int>>(
          url,
          options: Options(responseType: ResponseType.bytes),
        );
        final raw = response.data;
        if (raw != null && raw.isNotEmpty) {
          final updated = prev.copyWith(
            bytes: Uint8List.fromList(raw),
            isLoading: false,
            isExpired: false,
            error: null,
          );
          state = {...state, cacheKey: updated};
          return updated;
        }
      } on DioException catch (e) {
        final errStr = e.error?.toString() ?? e.message ?? '';
        if (errStr.contains('CERTIFICATE_VERIFY_FAILED') ||
            errStr.contains('HandshakeException')) {
          lastError = 'SSL certificate mismatch on media host';
        } else if (e.response?.statusCode == 403 || e.response?.statusCode == 410) {
          lastError = 'Media URL expired';
        } else {
          lastError = 'Unable to load media';
        }
      } catch (_) {
        lastError = 'Unable to load media';
      }
    }

    final failEntry = prev.copyWith(
      isLoading: false,
      error: lastError ?? 'Unable to load media',
    );
    state = {...state, cacheKey: failEntry};
    return failEntry;
  }

  void clear() {
    _inFlight.clear();
    state = {};
  }
}

final mediaCacheProvider =
    NotifierProvider<MediaCacheNotifier, Map<String, MediaCacheEntry>>(
  MediaCacheNotifier.new,
);
