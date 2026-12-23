import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/pipelines/data/crm_pipelines_repository.dart';
import 'package:wa_crm_mobile/features/crm/pipelines/domain/models/crm_pipeline_preset.dart';
import 'package:wa_crm_mobile/features/crm/pipelines/presentation/controllers/state/crm_pipelines_controller_state.dart';

export 'package:wa_crm_mobile/features/crm/pipelines/presentation/controllers/state/crm_pipelines_controller_state.dart';

part 'crm_pipelines_controller.g.dart';

@riverpod
class CrmPipelinesController extends _$CrmPipelinesController {
  CrmPipelinesRepository get _repo => ref.read(crmPipelinesRepositoryProvider);

  @override
  CrmPipelinesControllerState build() {
    Future.microtask(() {
      load();
      loadPresets();
    });
    return CrmPipelinesControllerState.initial();
  }

  Future<void> loadPresets() async {
    try {
      final list = await _repo.getPresets();
      if (!ref.mounted) return;
      state = state.copyWith(presets: list);
    } catch (_) {}
  }

  Future<void> load({String? selectId}) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final list = await _repo.getPipelines();
      if (!ref.mounted) return;
      final defaultPipeline = list.isEmpty
          ? null
          : list.firstWhere((p) => p.isDefault, orElse: () => list.first);
      final targetId = selectId ?? state.selectedPipelineId ?? defaultPipeline?.id;
      final chosen = list.where((p) => p.id == targetId).firstOrNull ??
          defaultPipeline;
      state = state.copyWith(
        pipelines: list,
        selectedPipelineId: chosen?.id,
        editableStages: chosen == null
            ? const []
            : chosen.stages.map(CrmEditableStage.fromStage).toList(),
        isDirty: false,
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

  void selectPipeline(String pipelineId) {
    final chosen = state.pipelines.where((p) => p.id == pipelineId).firstOrNull;
    if (chosen == null) return;
    state = state.copyWith(
      selectedPipelineId: chosen.id,
      editableStages: chosen.stages.map(CrmEditableStage.fromStage).toList(),
      isDirty: false,
    );
  }

  void addStage() {
    final list = [...state.editableStages];
    final insertIdx = list.indexWhere((s) => s.stageType != 'open');
    const newStage = CrmEditableStage(
      name: '',
      stageType: 'open',
      probability: 50,
    );
    if (insertIdx >= 0) {
      list.insert(insertIdx, newStage);
    } else {
      list.add(newStage);
    }
    state = state.copyWith(editableStages: list, isDirty: true);
  }

  void updateStage(int index, CrmEditableStage updated) {
    final list = [...state.editableStages];
    list[index] = updated;
    state = state.copyWith(editableStages: list, isDirty: true);
  }

  void moveStage(int from, int to) {
    if (to < 0 || to >= state.editableStages.length) return;
    final list = [...state.editableStages];
    final item = list.removeAt(from);
    list.insert(to, item);
    state = state.copyWith(editableStages: list, isDirty: true);
  }

  void removeStage(int index) {
    final list = [...state.editableStages]..removeAt(index);
    state = state.copyWith(editableStages: list, isDirty: true);
  }

  void discardChanges() {
    final chosen = state.selectedPipeline;
    if (chosen == null) return;
    state = state.copyWith(
      editableStages: chosen.stages.map(CrmEditableStage.fromStage).toList(),
      isDirty: false,
    );
  }

  Future<void> saveStages() async {
    final pid = state.selectedPipeline?.id;
    if (pid == null || !state.canSaveStages) return;
    state = state.copyWith(isMutating: true);
    try {
      await _repo.saveStages(pid, state.editableStages);
      await load(selectId: pid);
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<CrmPipeline> createFromPreset({
    required String industryKey,
    required String name,
    required bool isDefault,
  }) async {
    state = state.copyWith(isMutating: true);
    try {
      final created = await _repo.createFromPreset(
        industryKey: industryKey,
        name: name,
        isDefault: isDefault,
      );
      await load(selectId: created.id.isNotEmpty ? created.id : null);
      return created;
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> makeDefault(String pipelineId) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.makeDefault(pipelineId);
      await load(selectId: pipelineId);
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> deletePipeline(String pipelineId) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.deletePipeline(pipelineId);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }
}
