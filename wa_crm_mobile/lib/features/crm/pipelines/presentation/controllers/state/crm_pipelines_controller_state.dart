import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/pipelines/domain/models/crm_pipeline_preset.dart';

part 'crm_pipelines_controller_state.freezed.dart';

@freezed
abstract class CrmPipelinesControllerState with _$CrmPipelinesControllerState {
  const CrmPipelinesControllerState._();

  const factory CrmPipelinesControllerState({
    @Default([]) List<CrmPipeline> pipelines,
    @Default([]) List<CrmPipelinePreset> presets,
    String? selectedPipelineId,
    @Default([]) List<CrmEditableStage> editableStages,
    @Default(false) bool isDirty,
    @Default(true) bool isLoading,
    @Default(false) bool isMutating,
    String? errorMessage,
  }) = _CrmPipelinesControllerState;

  factory CrmPipelinesControllerState.initial() =>
      const CrmPipelinesControllerState();

  CrmPipeline? get selectedPipeline {
    if (pipelines.isEmpty) return null;
    if (selectedPipelineId != null) {
      final hits = pipelines.where((p) => p.id == selectedPipelineId);
      if (hits.isNotEmpty) return hits.first;
    }
    return pipelines.firstWhere(
      (p) => p.isDefault,
      orElse: () => pipelines.first,
    );
  }

  /// Exact web validation rules for `Save stages`.
  String? get stageValidationError {
    if (editableStages.any((s) => s.name.trim().isEmpty)) {
      return 'Every stage needs a name.';
    }
    final openCount =
        editableStages.where((s) => s.stageType == 'open').length;
    final wonCount = editableStages.where((s) => s.stageType == 'won').length;
    final lostCount =
        editableStages.where((s) => s.stageType == 'lost').length;
    if (openCount < 1) return 'Add at least one Open stage.';
    if (wonCount == 0) return 'Add one Won stage.';
    if (wonCount > 1) {
      return 'Only one Won stage is allowed. Change the others to Open.';
    }
    if (lostCount == 0) return 'Add one Lost stage.';
    if (lostCount > 1) {
      return 'Only one Lost stage is allowed. Change the others to Open.';
    }
    return null;
  }

  bool get canSaveStages => isDirty && stageValidationError == null;
}
