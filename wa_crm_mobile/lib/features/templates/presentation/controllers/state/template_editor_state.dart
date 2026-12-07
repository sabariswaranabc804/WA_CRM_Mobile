import 'package:wa_crm_mobile/features/templates/domain/models/template_params.dart';

class TemplateEditorState {
  final List<WhatsappFlowOption> flows;
  final bool loadingFlows;
  final bool isUploadingMedia;
  final bool isSubmitting;
  final String? errorMessage;
  final String channel;
  final String category;
  final String headerType;
  final bool showLivePreview;

  const TemplateEditorState({
    this.flows = const [],
    this.loadingFlows = false,
    this.isUploadingMedia = false,
    this.isSubmitting = false,
    this.errorMessage,
    this.channel = 'whatsapp',
    this.category = 'MARKETING',
    this.headerType = 'NONE',
    this.showLivePreview = false,
  });

  TemplateEditorState copyWith({
    List<WhatsappFlowOption>? flows,
    bool? loadingFlows,
    bool? isUploadingMedia,
    bool? isSubmitting,
    String? errorMessage,
    bool clearError = false,
    String? channel,
    String? category,
    String? headerType,
    bool? showLivePreview,
  }) {
    return TemplateEditorState(
      flows: flows ?? this.flows,
      loadingFlows: loadingFlows ?? this.loadingFlows,
      isUploadingMedia: isUploadingMedia ?? this.isUploadingMedia,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      channel: channel ?? this.channel,
      category: category ?? this.category,
      headerType: headerType ?? this.headerType,
      showLivePreview: showLivePreview ?? this.showLivePreview,
    );
  }
}
