import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/state/chat_template_composer_state.dart';
import 'package:wa_crm_mobile/features/templates/data/templates_repository.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template_params.dart';

export 'package:wa_crm_mobile/features/chat/presentation/controllers/state/chat_template_composer_state.dart';

class ChatTemplateComposerController extends Notifier<ChatTemplateComposerState> {
  @override
  ChatTemplateComposerState build() {
    Future.microtask(() => loadTemplates());
    return const ChatTemplateComposerState(isLoading: true);
  }

  TemplatesRepository get _repo => ref.read(templatesRepositoryProvider);

  Future<void> loadTemplates() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final items = await _repo.listTemplates(
        channel: 'whatsapp',
        status: 'approved',
      );
      if (!ref.mounted) return;
      state = state.copyWith(
        templates: items.where((t) => t.isApproved).toList(),
        isLoading: false,
      );
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: e is ApiException
            ? e.message
            : 'Unable to load approved WhatsApp templates.',
      );
    }
  }

  void setCategory(String category) {
    state = state.copyWith(selectedCategory: category);
  }

  void setSearch(String query) {
    state = state.copyWith(searchQuery: query.trim().toLowerCase());
  }

  void selectTemplate(MessageTemplate? template) {
    state = state.copyWith(
      selectedTemplate: template,
      clearSelectedTemplate: template == null,
    );
  }

  Future<TemplateMediaUploadResult?> uploadHeaderMedia({
    required String headerType,
    required String fileName,
    required String? filePath,
  }) async {
    state = state.copyWith(isUploadingMedia: true, clearError: true);
    try {
      final uploaded = await _repo.uploadHeaderMedia(
        headerType: headerType,
        fileName: fileName,
        filePath: filePath,
      );
      if (!ref.mounted) return null;
      state = state.copyWith(isUploadingMedia: false);
      return uploaded;
    } catch (e) {
      if (!ref.mounted) return null;
      state = state.copyWith(
        isUploadingMedia: false,
        errorMessage: e is ApiException ? e.message : 'Upload failed',
      );
      return null;
    }
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }
}

final chatTemplateComposerControllerProvider = NotifierProvider.autoDispose<
    ChatTemplateComposerController, ChatTemplateComposerState>(
  ChatTemplateComposerController.new,
);
