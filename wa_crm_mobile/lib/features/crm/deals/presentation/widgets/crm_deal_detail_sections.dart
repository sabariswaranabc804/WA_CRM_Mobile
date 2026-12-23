import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_params.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Horizontal tappable stage stepper for a deal's open pipeline stages.
class CrmDealStageStepper extends StatelessWidget {
  final List<CrmPipelineStage> stages;
  final String? currentStageId;
  final bool canMove;
  final ValueChanged<CrmPipelineStage> onStageTap;

  const CrmDealStageStepper({
    super.key,
    required this.stages,
    required this.currentStageId,
    required this.canMove,
    required this.onStageTap,
  });

  @override
  Widget build(BuildContext context) {
    final openStages = stages.where((s) => s.stageType == 'open').toList();
    if (openStages.isEmpty) return const SizedBox.shrink();
    final accent = AppColors.accent(context);
    final activeIndex = openStages.indexWhere((s) => s.id == currentStageId);

    return SizedBox(
      height: 54,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: openStages.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
        itemBuilder: (ctx, i) {
          final stage = openStages[i];
          final isCurrent = stage.id == currentStageId;
          final isCompleted = activeIndex >= 0 && i < activeIndex;
          return InkWell(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            onTap: (!canMove || isCurrent) ? null : () => onStageTap(stage),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: isCurrent
                    ? accent
                    : (isCompleted
                        ? accent.withValues(alpha: 0.14)
                        : Theme.of(ctx).colorScheme.surfaceContainerHighest),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${i + 1}. ${stage.name}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: isCurrent ? Colors.white : null,
                    ),
                  ),
                  Text(
                    '${stage.probability}%${stage.slaHours != null ? ' · SLA ${stage.slaHours}h' : ''}',
                    style: TextStyle(
                      fontSize: 10.5,
                      color: isCurrent
                          ? Colors.white.withValues(alpha: 0.85)
                          : AppColors.subtitle(ctx),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Inline activity logger card supporting Note, Call, and Meeting entries.
class CrmDealActivityLogger extends StatefulWidget {
  final bool isBusy;
  final Future<void> Function(CreateDealActivityParams params) onSubmit;

  const CrmDealActivityLogger({
    super.key,
    required this.isBusy,
    required this.onSubmit,
  });

  @override
  State<CrmDealActivityLogger> createState() => _CrmDealActivityLoggerState();
}

class _CrmDealActivityLoggerState extends State<CrmDealActivityLogger> {
  final _ctrl = TextEditingController();
  String _type = 'note';

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    await widget.onSubmit(CreateDealActivityParams(type: _type, body: text));
    if (mounted) _ctrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    final label = switch (_type) {
      'call' => 'Log call',
      'meeting' => 'Log meeting',
      _ => 'Log note',
    };
    return AppCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (final item in const [
                ('note', 'Note', Icons.note_outlined),
                ('call', 'Call', Icons.call_outlined),
                ('meeting', 'Meeting', Icons.groups_outlined),
              ])
                ChoiceChip(
                  avatar: Icon(item.$3, size: 16),
                  label: Text(item.$2),
                  selected: _type == item.$1,
                  onSelected: (_) => setState(() => _type = item.$1),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          AppInput(
            controller: _ctrl,
            hint: 'What happened? Anything the next person should know…',
            maxLines: 3,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: label,
            isLoading: widget.isBusy,
            onPressed: _send,
          ),
        ],
      ),
    );
  }
}

/// Modal bottom sheet to add a follow-up task to a deal.
class CrmDealAddTaskSheet extends StatefulWidget {
  final Future<void> Function(CreateDealTaskParams params) onSave;

  const CrmDealAddTaskSheet({super.key, required this.onSave});

  @override
  State<CrmDealAddTaskSheet> createState() => _CrmDealAddTaskSheetState();
}

class _CrmDealAddTaskSheetState extends State<CrmDealAddTaskSheet> {
  final _titleCtrl = TextEditingController();
  DateTime? _dueAt;
  bool _saving = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDue() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _dueAt ?? now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: DateTime(now.year + 3),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dueAt ?? now),
    );
    if (!mounted) return;
    setState(() {
      _dueAt = DateTime(
        date.year,
        date.month,
        date.day,
        time?.hour ?? 10,
        time?.minute ?? 0,
      );
    });
  }

  Future<void> _submit() async {
    final title = _titleCtrl.text.trim();
    if (title.isEmpty) {
      showAppSnack(context, 'Enter a task title', isError: true);
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.onSave(
        CreateDealTaskParams(
          title: title,
          dueAt: _dueAt?.toUtc().toIso8601String(),
        ),
      );
      if (mounted) Navigator.of(context).pop(true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.xl,
          AppSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AppSheetGrabber(),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'Add task',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.md),
            AppInput(
              controller: _titleCtrl,
              label: 'Task title *',
              hint: 'e.g. Call back with loan quote',
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              icon: const Icon(Icons.schedule_rounded, size: 18),
              label: Text(
                _dueAt == null
                    ? 'Set due date & time (optional)'
                    : 'Due: ${_dueAt!.day}/${_dueAt!.month}/${_dueAt!.year} ${_dueAt!.hour.toString().padLeft(2, '0')}:${_dueAt!.minute.toString().padLeft(2, '0')}',
              ),
              onPressed: _pickDue,
            ),
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: 'Save task',
              isLoading: _saving,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
