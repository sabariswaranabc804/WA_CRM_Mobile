import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/documents/data/crm_documents_repository.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';
import 'package:wa_crm_mobile/features/crm/documents/presentation/controllers/state/crm_documents_controller_state.dart';

export 'package:wa_crm_mobile/features/crm/documents/presentation/controllers/state/crm_documents_controller_state.dart';

part 'crm_documents_controller.g.dart';

@riverpod
class CrmDocumentsController extends _$CrmDocumentsController {
  CrmDocumentsRepository get _repo => ref.read(crmDocumentsRepositoryProvider);

  @override
  CrmDocumentsControllerState build() {
    Future.microtask(() => load());
    return CrmDocumentsControllerState.initial();
  }

  Future<void> setCategory(String category) async {
    if (state.category == category) return;
    state = state.copyWith(category: category);
    await load();
  }

  Future<void> setSearch(String query) async {
    state = state.copyWith(searchQuery: query);
    await load();
  }

  Future<void> applyFilters({
    required String relatedType,
    required String uploadedBy,
    required String tag,
  }) async {
    state = state.copyWith(
      relatedType: relatedType,
      uploadedBy: uploadedBy,
      selectedTag: tag,
    );
    await load();
  }

  Future<void> resetAllFilters() async {
    state = state.copyWith(
      category: 'all',
      relatedType: 'all',
      uploadedBy: 'all',
      selectedTag: 'all',
      searchQuery: '',
    );
    await load();
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final results = await Future.wait([
        _repo.getDocuments(
          category: state.category,
          search: state.searchQuery,
          relatedType: state.relatedType,
          uploadedBy: state.uploadedBy,
          tag: state.selectedTag,
        ),
        _repo.getStats(),
        _repo.getTags().catchError((_) => <String>[]),
      ]);
      if (!ref.mounted) return;
      state = state.copyWith(
        documents: results[0] as List<CrmDocumentItem>,
        stats: results[1] as CrmDocumentStats,
        tags: results[2] as List<String>,
        isLoading: false,
        errorMessage: null,
      );
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }

  Future<void> uploadDocument({
    required String filePath,
    required String fileName,
    String? name,
    required String category,
    String? description,
    String? tags,
    String? relatedType,
    String? relatedId,
    bool shareLinked = false,
  }) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.uploadDocument(
        filePath: filePath,
        fileName: fileName,
        name: name,
        category: category,
        description: description,
        tags: tags,
        relatedType: relatedType,
        relatedId: relatedId,
        shareLinked: shareLinked,
      );
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> updateDocument({
    required String id,
    required String name,
    required String category,
    String? tags,
    String? description,
  }) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.updateDocument(
        id: id,
        name: name,
        category: category,
        tags: tags,
        description: description,
      );
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> deleteDocument(String id) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.deleteDocument(id);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }
}
