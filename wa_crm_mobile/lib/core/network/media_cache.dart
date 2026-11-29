import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';

/// In-memory cache for authenticated media files downloaded from the server.
/// Keys are message IDs, values are the raw bytes.
class MediaCacheNotifier extends Notifier<Map<int, Uint8List>> {
  @override
  Map<int, Uint8List> build() {
    return {};
  }

  /// Returns cached bytes for [messageId] if available, otherwise downloads
  /// via authenticated GET /conversations/messages/:id/media.
  Future<Uint8List?> getMedia(int messageId) async {
    if (state.containsKey(messageId)) {
      return state[messageId];
    }

    try {
      final apiClient = ref.read(apiClientProvider);
      final url = '${ApiEndpoints.baseUrl}${ApiEndpoints.messageMedia(messageId)}';
      
      final response = await apiClient.dio.get<List<int>>(
        url,
        options: Options(
          responseType: ResponseType.bytes,
        ),
      );

      if (response.data != null) {
        final bytes = Uint8List.fromList(response.data!);
        state = {...state, messageId: bytes};
        return bytes;
      }
    } catch (_) {
      // Ignore download errors; UI can show placeholder
    }
    return null;
  }

  void clear() {
    state = {};
  }
}

final mediaCacheProvider =
    NotifierProvider<MediaCacheNotifier, Map<int, Uint8List>>(
  MediaCacheNotifier.new,
);
