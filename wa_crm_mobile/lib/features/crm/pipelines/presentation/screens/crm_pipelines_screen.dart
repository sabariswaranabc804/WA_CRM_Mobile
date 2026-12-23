import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/pipelines/presentation/controllers/crm_pipelines_controller.dart';
import 'package:wa_crm_mobile/features/crm/pipelines/presentation/widgets/crm_pipeline_preset_sheet.dart';
import 'package:wa_crm_mobile/features/crm/pipelines/presentation/widgets/crm_pipeline_stage_editor_card.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmPipelinesScreen extends ConsumerWidget {
  const CrmPipelinesScreen({super.key});

  Future<void> _openCreateFromPreset(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final state = ref.read(crmPipelinesControllerProvider);
    final controller = ref.read(crmPipelinesControllerProvider.notifier);
    if (state.presets.isEmpty) await controller.loadPresets();
    if (!context.mounted) return;
    await showAppBottomSheet<bool>(
      context,
      builder: (_) => CrmPipelinePresetSheet(
        presets: ref.read(crmPipelinesControllerProvider).presets,
        onCreate: ({
          required String industryKey,
          required String name,
          required bool isDefault,
        }) =>
            controller.createFromPreset(
          industryKey: industryKey,
          name: name,
          isDefault: isDefault,
        ),
      ),
    );
  }

  Future<void> _confirmMakeDefault(
    BuildContext context,
    WidgetRef ref,
    CrmPipeline pipeline,
  ) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Set default pipeline?',
      message: 'Make "${pipeline.name}" the default pipeline for new deals?',
      confirmLabel: 'Make default',
      icon: Icons.star_outline_rounded,
    );
    if (!ok || !context.mounted) return;
    try {
      await ref
          .read(crmPipelinesControllerProvider.notifier)
          .makeDefault(pipeline.id);
      if (context.mounted) showAppSnack(context, '${pipeline.name} is now default');
    } catch (e) {
      if (context.mounted) {
        showAppSnack(context, apiErrorMessage(e), isError: true);
      }
    }
  }

  Future<void> _confirmDeletePipeline(
    BuildContext context,
    WidgetRef ref,
    CrmPipeline pipeline,
  ) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Archive pipeline?',
      message:
          'Archive "${pipeline.name}"? Pipelines with open deals cannot be archived.',
      confirmLabel: 'Archive',
      destructive: true,
      icon: Icons.delete_outline_rounded,
    );
    if (!ok || !context.mounted) return;
    try {
      await ref
          .read(crmPipelinesControllerProvider.notifier)
          .deletePipeline(pipeline.id);
      if (context.mounted) showAppSnack(context, 'Pipeline archived');
    } catch (e) {
      if (context.mounted) {
        showAppSnack(context, apiErrorMessage(e), isError: true);
      }
    }
  }

  Future<void> _saveStages(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(crmPipelinesControllerProvider.notifier).saveStages();
      if (context.mounted) showAppSnack(context, 'Stages saved');
    } catch (e) {
      if (context.mounted) {
        showAppSnack(context, apiErrorMessage(e), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!can(ref, 'pipeline.manage')) {
      return Scaffold(
        appBar: AppBar(title: const Text('Pipelines')),
        body: const NoAccessView(moduleName: 'Pipelines'),
      );
    }

    final state = ref.watch(crmPipelinesControllerProvider);
    final controller = ref.read(crmPipelinesControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pipelines'),
        actions: [
          if (state.isDirty)
            TextButton(
              onPressed: controller.discardChanges,
              child: const Text('Discard'),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openCreateFromPreset(context, ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('New from preset'),
      ),
      body: RefreshIndicator(
        onRefresh: controller.load,
        child: _buildBody(context, ref, state, controller),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    CrmPipelinesControllerState state,
    CrmPipelinesController controller,
  ) {
    if (state.isLoading && state.pipelines.isEmpty) {
      return const AppLoader();
    }
    if (state.errorMessage != null && state.pipelines.isEmpty) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: controller.load,
      );
    }
    final selected = state.selectedPipeline;
    if (selected == null) {
      return AppEmptyState(
        icon: Icons.alt_route_rounded,
        title: 'No pipelines configured',
        action: FilledButton.icon(
          onPressed: () => _openCreateFromPreset(context, ref),
          icon: const Icon(Icons.add_rounded, size: 18),
          label: const Text('New from preset'),
        ),
      );
    }

    final validationErr = state.stageValidationError;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        104,
      ),
      children: [
        // Pipeline switcher chips
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: state.pipelines.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
            itemBuilder: (_, i) {
              final p = state.pipelines[i];
              return ChoiceChip(
                label: Text('${p.name} (${p.leadCount})'),
                selected: p.id == selected.id,
                onSelected: (_) => controller.selectPipeline(p.id),
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.md),

        // Pipeline header card with Make default & Delete/Archive
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      selected.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  if (selected.isDefault)
                    const AppBadge(label: 'Default')
                  else
                    TextButton(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                      ),
                      onPressed: () =>
                          _confirmMakeDefault(context, ref, selected),
                      child: const Text('Make default'),
                    ),
                  if (state.pipelines.length > 1)
                    IconButton(
                      tooltip: 'Archive pipeline',
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        color: AppColors.danger,
                      ),
                      onPressed: () =>
                          _confirmDeletePipeline(context, ref, selected),
                    ),
                ],
              ),
              if (selected.industryKey != null &&
                  selected.industryKey!.isNotEmpty) ...[
                const SizedBox(height: 2),
                AppBadge(label: selected.industryKey!),
              ],
              const SizedBox(height: 6),
              Text(
                '${selected.leadCount} deals · ${state.editableStages.length} stages',
                style: TextStyle(
                  fontSize: 12.5,
                  color: AppColors.subtitle(context),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),

        // Dirty / Validation status bar
        if (state.isDirty || validationErr != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(
              validationErr ?? 'Unsaved changes',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: validationErr != null
                    ? AppColors.danger
                    : AppColors.warning,
              ),
            ),
          ),

        // Editable stage cards
        ...List.generate(state.editableStages.length, (i) {
          final stage = state.editableStages[i];
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: CrmPipelineStageEditorCard(
              key: ValueKey('${selected.id}-${stage.id ?? 'new'}-$i'),
              index: i,
              total: state.editableStages.length,
              stage: stage,
              onChanged: (updated) => controller.updateStage(i, updated),
              onMoveUp: i > 0 ? () => controller.moveStage(i, i - 1) : null,
              onMoveDown: i < state.editableStages.length - 1
                  ? () => controller.moveStage(i, i + 1)
                  : null,
              onRemove: () => controller.removeStage(i),
            ),
          );
        }),

        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 46,
                child: OutlinedButton.icon(
                  onPressed: controller.addStage,
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Add stage'),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: SizedBox(
                height: 46,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accent(context),
                  ),
                  onPressed: (state.canSaveStages && !state.isMutating)
                      ? () => _saveStages(context, ref)
                      : null,
                  child: state.isMutating
                      ? AppLoader.inline()
                      : const Text('Save stages'),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
