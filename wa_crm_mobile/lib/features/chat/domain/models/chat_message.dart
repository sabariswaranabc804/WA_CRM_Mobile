import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_pagination.dart';

part 'chat_message.freezed.dart';
part 'chat_message.g.dart';

String _stringFromJson(Object? value) => value?.toString() ?? '';

String? _nullableStringFromJson(Object? value) => value?.toString();

@freezed
abstract class ChatThreadResponse with _$ChatThreadResponse {
  const factory ChatThreadResponse({
    @Default(true) bool success,
    @Default([]) List<ChatThreadEntry> data,
    ChatPagination? pagination,
  }) = _ChatThreadResponse;

  factory ChatThreadResponse.fromJson(Map<String, dynamic> json) =>
      _$ChatThreadResponseFromJson(json);
}

@freezed
abstract class ChatTemplateButton with _$ChatTemplateButton {
  const factory ChatTemplateButton({
    @Default('QUICK_REPLY') String type,
    @Default('') String text,
    String? url,
    @JsonKey(name: 'url_example') String? urlExample,
    @JsonKey(name: 'phone_number') String? phoneNumber,
  }) = _ChatTemplateButton;

  factory ChatTemplateButton.fromJson(Map<String, dynamic> json) =>
      _$ChatTemplateButtonFromJson(json);
}

@freezed
abstract class ChatTemplatePayload with _$ChatTemplatePayload {
  const factory ChatTemplatePayload({
    @JsonKey(fromJson: _stringFromJson) required String id,
    @Default('') String name,
    @JsonKey(name: 'header_type') String? headerType,
    @JsonKey(name: 'header_text') String? headerText,
    @JsonKey(name: 'header_media_url') String? headerMediaUrl,
    @JsonKey(name: 'footer_text') String? footerText,
    @Default([]) List<ChatTemplateButton> buttons,
  }) = _ChatTemplatePayload;

  factory ChatTemplatePayload.fromJson(Map<String, dynamic> json) =>
      _$ChatTemplatePayloadFromJson(json);
}

@freezed
abstract class ChatThreadEntry with _$ChatThreadEntry {
  const ChatThreadEntry._();

  const factory ChatThreadEntry({
    @JsonKey(fromJson: _stringFromJson) required String id,
    @JsonKey(name: 'conversation_id', fromJson: _stringFromJson)
    @Default('')
    String conversationId,
    @JsonKey(name: 'tenant_id', fromJson: _nullableStringFromJson)
    String? tenantId,
    @JsonKey(name: 'entry_type') @Default('message') String entryType,
    @Default('inbound') String direction,
    @JsonKey(name: 'sender_type') String? senderType,
    @JsonKey(name: 'sender_id', fromJson: _nullableStringFromJson)
    String? senderId,
    @JsonKey(name: 'content_type') @Default('text') String contentType,
    String? body,
    @JsonKey(name: 'template_id', fromJson: _nullableStringFromJson)
    String? templateId,
    @JsonKey(name: 'provider_message_id') String? providerMessageId,
    @Default('sent') String status,
    @JsonKey(name: 'error_message') String? errorMessage,
    @JsonKey(name: 'author_user_id', fromJson: _nullableStringFromJson)
    String? authorUserId,
    @JsonKey(name: 'author_name') String? authorName,
    @JsonKey(name: 'created_by_name') String? createdByName,
    @JsonKey(name: 'created_at') String? createdAt,
    ChatTemplatePayload? template,
    Map<String, dynamic>? metadata,

    // Client-only optimistic state (ignored by JSON serialization).
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool isOptimistic,
    @JsonKey(includeFromJson: false, includeToJson: false)
    String? localFilePath,
  }) = _ChatThreadEntry;

  factory ChatThreadEntry.fromJson(Map<String, dynamic> json) =>
      _$ChatThreadEntryFromJson(json);

  bool get isNote => entryType == 'note';
  bool get isOutbound => !isNote && direction == 'outbound';
  bool get isInbound => !isNote && direction == 'inbound';
  bool get isSystem => senderType == 'system';
  bool get isQueued => status == 'queued';
  bool get hasFailed => status == 'failed';
  bool get isDelivered => status == 'delivered' || status == 'read';
  bool get isRead => status == 'read';

  String get displayAuthor =>
      authorName ?? createdByName ?? (isSystem ? 'System' : 'Agent');

  String? get whatsappMessageType =>
      metadata?['whatsapp_message_type']?.toString();

  bool get isInteractiveFlow =>
      whatsappMessageType == 'interactive' &&
      metadata?['interactive_type']?.toString() == 'flow';

  bool get isButtonReply => whatsappMessageType == 'button';

  String? get quotedProviderMessageId {
    final context = metadata?['context'];
    if (context is Map) {
      return context['id']?.toString();
    }
    return null;
  }

  /// Prefers persistent S3 URL inside metadata.template_send over expiring Meta CDN URL.
  String? get templateHeaderMediaUrl {
    final templateSend = metadata?['template_send'];
    if (templateSend is Map) {
      final url = templateSend['header_media_url']?.toString();
      if (url != null && url.isNotEmpty) return url;
    }
    final fallback = template?.headerMediaUrl;
    if (fallback != null && fallback.isNotEmpty) return fallback;
    return null;
  }

  /// Ordered candidate URLs for template headers (Meta CDN first for valid TLS,
  /// then S3 URL as fallback if Meta URL expired).
  List<String> get templateHeaderMediaCandidates {
    final urls = <String>[];
    final metaUrl = template?.headerMediaUrl;
    if (metaUrl != null && metaUrl.isNotEmpty) {
      urls.add(metaUrl);
    }
    final templateSend = metadata?['template_send'];
    if (templateSend is Map) {
      final s3Url = templateSend['header_media_url']?.toString();
      if (s3Url != null && s3Url.isNotEmpty && !urls.contains(s3Url)) {
        urls.add(s3Url);
      }
    }
    return urls;
  }

  Map<String, dynamic>? get mediaMetadata {
    final section = metadata?[contentType];
    if (section is Map<String, dynamic>) return section;
    if (section is Map) return Map<String, dynamic>.from(section);
    return null;
  }

  String? get mediaFilename => mediaMetadata?['filename']?.toString();
  String? get mediaMimeType => mediaMetadata?['mime_type']?.toString();
  String? get mediaDirectUrl => mediaMetadata?['url']?.toString();

  String get displayBody {
    if (body != null && body!.trim().isNotEmpty) return body!;
    if (template?.headerText != null && template!.headerText!.isNotEmpty) {
      return template!.headerText!;
    }
    switch (contentType) {
      case 'image':
        return 'Photo';
      case 'video':
        return 'Video';
      case 'audio':
        return 'Voice message';
      case 'document':
        return mediaFilename ?? 'Document';
      case 'location':
        return 'Location';
      case 'contacts':
        return 'Contact card';
      case 'sticker':
        return 'Sticker';
      case 'reaction':
        return 'Reaction';
      case 'template':
        return template?.name ?? 'Template message';
      default:
        return '(no content)';
    }
  }
}
