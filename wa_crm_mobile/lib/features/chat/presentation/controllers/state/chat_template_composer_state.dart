import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';

class ChatTemplateComposerState {
  final List<MessageTemplate> templates;
  final bool isLoading;
  final bool isUploadingMedia;
  final String? errorMessage;
  final String selectedCategory;
  final String searchQuery;
  final MessageTemplate? selectedTemplate;

  const ChatTemplateComposerState({
    this.templates = const [],
    this.isLoading = true,
    this.isUploadingMedia = false,
    this.errorMessage,
    this.selectedCategory = 'all',
    this.searchQuery = '',
    this.selectedTemplate,
  });

  List<MessageTemplate> get filteredTemplates {
    return templates.where((t) {
      if (selectedCategory != 'all' &&
          t.category.toUpperCase() != selectedCategory.toUpperCase()) {
        return false;
      }
      if (searchQuery.isEmpty) return true;
      return t.name.toLowerCase().contains(searchQuery) ||
          t.bodyText.toLowerCase().contains(searchQuery) ||
          t.headerText.toLowerCase().contains(searchQuery);
    }).toList();
  }

  ChatTemplateComposerState copyWith({
    List<MessageTemplate>? templates,
    bool? isLoading,
    bool? isUploadingMedia,
    String? errorMessage,
    bool clearError = false,
    String? selectedCategory,
    String? searchQuery,
    MessageTemplate? selectedTemplate,
    bool clearSelectedTemplate = false,
  }) {
    return ChatTemplateComposerState(
      templates: templates ?? this.templates,
      isLoading: isLoading ?? this.isLoading,
      isUploadingMedia: isUploadingMedia ?? this.isUploadingMedia,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedTemplate: clearSelectedTemplate
          ? null
          : (selectedTemplate ?? this.selectedTemplate),
    );
  }
}
