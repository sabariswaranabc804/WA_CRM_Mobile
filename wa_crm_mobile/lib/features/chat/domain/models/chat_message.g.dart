// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatThreadResponse _$ChatThreadResponseFromJson(Map<String, dynamic> json) =>
    _ChatThreadResponse(
      success: json['success'] as bool? ?? true,
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => ChatThreadEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      pagination: json['pagination'] == null
          ? null
          : ChatPagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChatThreadResponseToJson(_ChatThreadResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'data': instance.data,
      'pagination': instance.pagination,
    };

_ChatTemplateButton _$ChatTemplateButtonFromJson(Map<String, dynamic> json) =>
    _ChatTemplateButton(
      type: json['type'] as String? ?? 'QUICK_REPLY',
      text: json['text'] as String? ?? '',
      url: json['url'] as String?,
      urlExample: json['url_example'] as String?,
      phoneNumber: json['phone_number'] as String?,
    );

Map<String, dynamic> _$ChatTemplateButtonToJson(_ChatTemplateButton instance) =>
    <String, dynamic>{
      'type': instance.type,
      'text': instance.text,
      'url': instance.url,
      'url_example': instance.urlExample,
      'phone_number': instance.phoneNumber,
    };

_ChatTemplatePayload _$ChatTemplatePayloadFromJson(Map<String, dynamic> json) =>
    _ChatTemplatePayload(
      id: _stringFromJson(json['id']),
      name: json['name'] as String? ?? '',
      headerType: json['header_type'] as String?,
      headerText: json['header_text'] as String?,
      headerMediaUrl: json['header_media_url'] as String?,
      footerText: json['footer_text'] as String?,
      buttons:
          (json['buttons'] as List<dynamic>?)
              ?.map(
                (e) => ChatTemplateButton.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ChatTemplatePayloadToJson(
  _ChatTemplatePayload instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'header_type': instance.headerType,
  'header_text': instance.headerText,
  'header_media_url': instance.headerMediaUrl,
  'footer_text': instance.footerText,
  'buttons': instance.buttons,
};

_ChatThreadEntry _$ChatThreadEntryFromJson(Map<String, dynamic> json) =>
    _ChatThreadEntry(
      id: _stringFromJson(json['id']),
      conversationId: json['conversation_id'] == null
          ? ''
          : _stringFromJson(json['conversation_id']),
      tenantId: _nullableStringFromJson(json['tenant_id']),
      entryType: json['entry_type'] as String? ?? 'message',
      direction: json['direction'] as String? ?? 'inbound',
      senderType: json['sender_type'] as String?,
      senderId: _nullableStringFromJson(json['sender_id']),
      contentType: json['content_type'] as String? ?? 'text',
      body: json['body'] as String?,
      templateId: _nullableStringFromJson(json['template_id']),
      providerMessageId: json['provider_message_id'] as String?,
      status: json['status'] as String? ?? 'sent',
      errorMessage: json['error_message'] as String?,
      authorUserId: _nullableStringFromJson(json['author_user_id']),
      authorName: json['author_name'] as String?,
      createdByName: json['created_by_name'] as String?,
      createdAt: json['created_at'] as String?,
      template: json['template'] == null
          ? null
          : ChatTemplatePayload.fromJson(
              json['template'] as Map<String, dynamic>,
            ),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ChatThreadEntryToJson(_ChatThreadEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'conversation_id': instance.conversationId,
      'tenant_id': instance.tenantId,
      'entry_type': instance.entryType,
      'direction': instance.direction,
      'sender_type': instance.senderType,
      'sender_id': instance.senderId,
      'content_type': instance.contentType,
      'body': instance.body,
      'template_id': instance.templateId,
      'provider_message_id': instance.providerMessageId,
      'status': instance.status,
      'error_message': instance.errorMessage,
      'author_user_id': instance.authorUserId,
      'author_name': instance.authorName,
      'created_by_name': instance.createdByName,
      'created_at': instance.createdAt,
      'template': instance.template,
      'metadata': instance.metadata,
    };
