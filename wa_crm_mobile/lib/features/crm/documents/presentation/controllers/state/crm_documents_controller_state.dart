import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';

part 'crm_documents_controller_state.freezed.dart';

@freezed
abstract class CrmDocumentsControllerState with _$CrmDocumentsControllerState {
  const CrmDocumentsControllerState._();

  const factory CrmDocumentsControllerState({
    @Default([]) List<CrmDocumentItem> documents,
    CrmDocumentStats? stats,
    @Default([]) List<String> tags,
    @Default('all') String category,
    @Default('all') String relatedType,
    @Default('all') String uploadedBy,
    @Default('all') String selectedTag,
    @Default('') String searchQuery,
    @Default(true) bool isLoading,
    @Default(false) bool isMutating,
    String? errorMessage,
  }) = _CrmDocumentsControllerState;

  factory CrmDocumentsControllerState.initial() =>
      const CrmDocumentsControllerState();

  int get activeFilterCount {
    var count = 0;
    if (relatedType != 'all') count++;
    if (uploadedBy != 'all') count++;
    if (selectedTag != 'all') count++;
    return count;
  }

  bool get hasAnyFilter =>
      category != 'all' ||
      activeFilterCount > 0 ||
      searchQuery.trim().isNotEmpty;
}
