import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/documents/data/crm_documents_repository.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';

class CrmDocumentsState {
  final List<CrmDocumentItem> documents;
  final CrmDocumentStats? stats;
  final String category;
  final String searchQuery;
  final bool isLoading;
  final String? errorMessage;

  const CrmDocumentsState({
    this.documents = const [],
    this.stats,
    this.category = 'all',
    this.searchQuery = '',
    this.isLoading = true,
    this.errorMessage,
  });

  CrmDocumentsState copyWith({
    List<CrmDocumentItem>? documents,
    CrmDocumentStats? stats,
    String? category,
    String? searchQuery,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CrmDocumentsState(
      documents: documents ?? this.documents,
      stats: stats ?? this.stats,
      category: category ?? this.category,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class CrmDocumentsController extends Notifier<CrmDocumentsState> {
  @override
  CrmDocumentsState build() {
    Future.microtask(() => load());
    return const CrmDocumentsState(isLoading: true);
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

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final repo = ref.read(crmDocumentsRepositoryProvider);
      final results = await Future.wait([
        repo.getDocuments(
          category: state.category,
          search: state.searchQuery,
        ),
        repo.getStats(),
      ]);
      if (!ref.mounted) return;
      state = state.copyWith(
        documents: results[0] as List<CrmDocumentItem>,
        stats: results[1] as CrmDocumentStats,
        isLoading: false,
        clearError: true,
      );
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }
}

final crmDocumentsControllerProvider =
    NotifierProvider.autoDispose<CrmDocumentsController, CrmDocumentsState>(
  CrmDocumentsController.new,
);
