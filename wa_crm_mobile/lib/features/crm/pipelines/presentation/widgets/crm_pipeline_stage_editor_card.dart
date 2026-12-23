import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/pipelines/domain/models/crm_pipeline_preset.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Inline editable stage card matching web Stage Editor (Order, Name, Type, Probability, SLA, Remove).
class CrmPipelineStageEditorCard extends StatefulWidget {
  final int index;
  final int total;
  final CrmEditableStage stage;
  final ValueChanged<CrmEditableStage> onChanged;
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;
  final VoidCallback onRemove;

  const CrmPipelineStageEditorCard({
    super.key,
    required this.index,
    required this.total,
    required this.stage,
    required this.onChanged,
    required this.onMoveUp,
    required this.onMoveDown,
    required this.onRemove,
  });

  @override
  State<CrmPipelineStageEditorCard> createState() =>
      _CrmPipelineStageEditorCardState();
}

class _CrmPipelineStageEditorCardState
    extends State<CrmPipelineStageEditorCard> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _probCtrl;
  late final TextEditingController _slaCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.stage.name);
    _probCtrl = TextEditingController(text: '${widget.stage.probability}');
    _slaCtrl = TextEditingController(
      text: widget.stage.slaHours == null ? '' : '${widget.stage.slaHours}',
    );
  }

  @override
  void didUpdateWidget(covariant CrmPipelineStageEditorCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_nameCtrl.text != widget.stage.name) {
      _nameCtrl.text = widget.stage.name;
    }
    final nextProb = '${widget.stage.probability}';
    if (_probCtrl.text != nextProb) _probCtrl.text = nextProb;
    final nextSla =
        widget.stage.slaHours == null ? '' : '${widget.stage.slaHours}';
    if (_slaCtrl.text != nextSla) _slaCtrl.text = nextSla;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _probCtrl.dispose();
    _slaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.stage;
    return AppCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 13,
                backgroundColor:
                    AppColors.accent(context).withValues(alpha: 0.12),
                child: Text(
                  '${widget.index + 1}',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.accent(context),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              IconButton(
                tooltip: 'Move up',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.arrow_upward_rounded, size: 18),
                onPressed: widget.onMoveUp,
              ),
              IconButton(
                tooltip: 'Move down',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.arrow_downward_rounded, size: 18),
                onPressed: widget.onMoveDown,
              ),
              const Spacer(),
              AppBadge.status(s.stageType),
              IconButton(
                tooltip: 'Remove stage',
                visualDensity: VisualDensity.compact,
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  size: 19,
                  color: AppColors.danger,
                ),
                onPressed: widget.onRemove,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          TextFormField(
            controller: _nameCtrl,
            decoration: const InputDecoration(
              labelText: 'Stage name',
              border: OutlineInputBorder(),
              isDense: true,
            ),
            onChanged: (v) => widget.onChanged(s.copyWith(name: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                flex: 4,
                child: DropdownButtonFormField<String>(
                  initialValue: const ['open', 'won', 'lost'].contains(s.stageType)
                      ? s.stageType
                      : 'open',
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Type',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  items: const [
                    DropdownMenuItem(value: 'open', child: Text('Open')),
                    DropdownMenuItem(value: 'won', child: Text('Won')),
                    DropdownMenuItem(value: 'lost', child: Text('Lost')),
                  ],
                  onChanged: (v) {
                    if (v != null) widget.onChanged(s.copyWith(stageType: v));
                  },
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                flex: 3,
                child: TextFormField(
                  controller: _probCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Prob %',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  onChanged: (v) {
                    final parsed = int.tryParse(v.trim()) ?? 0;
                    widget.onChanged(
                      s.copyWith(probability: parsed.clamp(0, 100)),
                    );
                  },
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                flex: 3,
                child: TextFormField(
                  controller: _slaCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'SLA (h)',
                    hintText: '—',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  onChanged: (v) {
                    final trimmed = v.trim();
                    if (trimmed.isEmpty) {
                      widget.onChanged(s.copyWith(clearSla: true));
                    } else {
                      widget.onChanged(
                        s.copyWith(slaHours: int.tryParse(trimmed)),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
