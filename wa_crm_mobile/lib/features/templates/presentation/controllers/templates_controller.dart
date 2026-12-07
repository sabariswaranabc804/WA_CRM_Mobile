import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/templates/data/templates_repository.dart';
import 'package:wa_crm_mobile/features/templates/presentation/controllers/state/templates_controller_state.dart';

part 'templates_controller.g.dart';

@riverpod
class TemplatesController extends _$TemplatesController {
  int _requestId = 0;

  @override
  TemplatesControllerState build() {
    Future.microtask(() => loadTemplates());
    return const TemplatesControllerState(isLoading: true);
  }

  TemplatesRepository get _repo => ref.read(templatesRepositoryProvider);

  Future<void> loadTemplates({bool refresh = false}) async {
    final reqId = ++_requestId;
    if (!refresh) {
      state = state.copyWith(isLoading: true, errorMessage: null);
    }

    try {
      final items = await _repo.listTemplates(
        channel: state.selectedChannel,
        category: state.selectedCategory,
        status: state.selectedStatus,
      );
      if (!ref.mounted || reqId != _requestId) return;

      state = state.copyWith(
        templates: items,
        isLoading: false,
        errorMessage: null,
      );
    } catch (e) {
      if (!ref.mounted || reqId != _requestId) return;
      final msg = e is ApiException ? e.message : 'Failed to load templates';
      state = state.copyWith(isLoading: false, errorMessage: msg);
    }
  }

  Future<(String? message, String? error)> syncMetaTemplates() async {
    state = state.copyWith(isSyncing: true, errorMessage: null);
    try {
      final result = await _repo.syncTemplates();
      if (!ref.mounted) return (null, null);
      final summary = result.summaryMessage;
      state = state.copyWith(isSyncing: false, syncBanner: summary);
      await loadTemplates(refresh: true);
      return (summary, null);
    } catch (e) {
      if (!ref.mounted) return (null, null);
      final msg = e is ApiException ? e.message : 'Meta sync failed';
      state = state.copyWith(isSyncing: false);
      return (null, msg);
    }
  }

  void dismissSyncBanner() {
    state = state.copyWith(syncBanner: null);
  }

  void selectChannel(String channel) {
    if (state.selectedChannel == channel) return;
    state = state.copyWith(selectedChannel: channel, syncBanner: null);
    loadTemplates();
  }

  void selectCategory(String category) {
    if (state.selectedCategory == category) return;
    state = state.copyWith(selectedCategory: category);
    loadTemplates();
  }

  void selectStatus(String status) {
    if (state.selectedStatus == status) return;
    state = state.copyWith(selectedStatus: status);
    loadTemplates();
  }

  void search(String query) {
    state = state.copyWith(searchQuery: query);
  }

  Future<String?> submitTemplate(int id) async {
    try {
      await _repo.submitTemplate(id);
      await loadTemplates(refresh: true);
      return null;
    } catch (e) {
      return e is ApiException ? e.message : 'Failed to submit template';
    }
  }

  Future<String?> checkStatus(int id) async {
    try {
      await _repo.checkTemplateStatus(id);
      await loadTemplates(refresh: true);
      return null;
    } catch (e) {
      return e is ApiException ? e.message : 'Failed to check review status';
    }
  }

  Future<String?> duplicateTemplate(int id) async {
    try {
      await _repo.duplicateTemplate(id);
      await loadTemplates(refresh: true);
      return null;
    } catch (e) {
      return e is ApiException ? e.message : 'Failed to duplicate template';
    }
  }

  Future<String?> deleteTemplate(int id) async {
    try {
      await _repo.deleteTemplate(id);
      state = state.copyWith(
        templates: state.templates.where((t) => t.id != id).toList(),
      );
      return null;
    } catch (e) {
      return e is ApiException ? e.message : 'Failed to delete template';
    }
  }
}
