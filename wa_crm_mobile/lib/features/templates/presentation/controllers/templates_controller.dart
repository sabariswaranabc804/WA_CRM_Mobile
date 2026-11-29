import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/features/templates/data/templates_repository.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';

class TemplatesState {
  final List<MessageTemplate> templates;
  final bool isLoading;
  final bool isSyncing;
  final String selectedCategory;
  final String searchQuery;
  final String? errorMessage;

  const TemplatesState({
    this.templates = const [],
    this.isLoading = true,
    this.isSyncing = false,
    this.selectedCategory = 'all',
    this.searchQuery = '',
    this.errorMessage,
  });

  TemplatesState copyWith({
    List<MessageTemplate>? templates,
    bool? isLoading,
    bool? isSyncing,
    String? selectedCategory,
    String? searchQuery,
    String? errorMessage,
  }) {
    return TemplatesState(
      templates: templates ?? this.templates,
      isLoading: isLoading ?? this.isLoading,
      isSyncing: isSyncing ?? this.isSyncing,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: errorMessage,
    );
  }
}

class TemplatesNotifier extends Notifier<TemplatesState> {
  @override
  TemplatesState build() {
    loadTemplates();
    return const TemplatesState();
  }

  TemplatesRepository get _repo => ref.read(templatesRepositoryProvider);

  Future<void> loadTemplates() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final items = await _repo.listTemplates(
        category: state.selectedCategory,
        search: state.searchQuery,
      );
      state = state.copyWith(templates: items, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load templates: $e',
      );
    }
  }

  Future<void> syncMetaTemplates() async {
    state = state.copyWith(isSyncing: true, errorMessage: null);
    try {
      await _repo.syncTemplates();
      await loadTemplates();
    } catch (e) {
      state = state.copyWith(
        errorMessage: 'Meta sync failed: $e',
      );
    } finally {
      state = state.copyWith(isSyncing: false);
    }
  }

  void selectCategory(String category) {
    if (state.selectedCategory == category) return;
    state = state.copyWith(selectedCategory: category);
    loadTemplates();
  }

  void search(String query) {
    if (state.searchQuery == query) return;
    state = state.copyWith(searchQuery: query);
    loadTemplates();
  }
}

final templatesControllerProvider =
    NotifierProvider<TemplatesNotifier, TemplatesState>(
  TemplatesNotifier.new,
);
