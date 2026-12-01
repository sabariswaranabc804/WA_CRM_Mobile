import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/features/templates/presentation/widgets/whatsapp_template_preview.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class TemplateCard extends StatelessWidget {
  final MessageTemplate template;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDuplicate;
  final VoidCallback? onDelete;
  final VoidCallback? onSubmit;
  final VoidCallback? onCheckStatus;

  const TemplateCard({
    super.key,
    required this.template,
    this.onTap,
    this.onEdit,
    this.onDuplicate,
    this.onDelete,
    this.onSubmit,
    this.onCheckStatus,
  });

  @override
  Widget build(BuildContext context) {
    final t = template;
    final subtitleColor = AppColors.subtitle(context);
    final hasRejection =
        t.isRejected && (t.rejectionReason ?? '').trim().isNotEmpty &&
        t.rejectionReason!.trim().toUpperCase() != 'NONE';

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Name + Status + Channel/Language
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${t.channel.toUpperCase()} • ${t.language.toUpperCase()}${t.category.isNotEmpty ? ' • ${t.category.toUpperCase()}' : ''}',
                      style: TextStyle(fontSize: 11.5, color: subtitleColor),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              AppBadge.status(_statusLabel(t.normalizedStatus)),
            ],
          ),

          if (hasRejection) ...[
            const SizedBox(height: AppSpacing.sm),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: AppColors.danger50,
                borderRadius: BorderRadius.circular(AppRadius.sm),
                border: Border.all(color: AppColors.danger200),
              ),
              child: Text(
                'Rejected: ${t.rejectionReason}',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.danger700,
                ),
              ),
            ),
          ],

          const SizedBox(height: AppSpacing.sm),
          WhatsAppTemplatePreview(template: t),

          // Workflow + Action Bar
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              if (onSubmit != null)
                FilledButton.icon(
                  onPressed: onSubmit,
                  icon: const Icon(Icons.send_rounded, size: 15),
                  label: const Text('Submit for review'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accent(context),
                    foregroundColor: Colors.white,
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: 8,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              else if (onCheckStatus != null)
                OutlinedButton.icon(
                  onPressed: onCheckStatus,
                  icon: const Icon(Icons.sync_rounded, size: 15),
                  label: const Text('Check status'),
                  style: OutlinedButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: 8,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              else
                Text(
                  'ID #${t.id}',
                  style: TextStyle(fontSize: 11.5, color: subtitleColor),
                ),

              const Spacer(),

              if (onEdit != null)
                IconButton(
                  tooltip: 'Edit template',
                  visualDensity: VisualDensity.compact,
                  onPressed: onEdit,
                  icon: Icon(
                    Icons.edit_outlined,
                    size: 19,
                    color: AppColors.subtitle(context),
                  ),
                ),
              if (onDuplicate != null)
                IconButton(
                  tooltip: 'Duplicate template',
                  visualDensity: VisualDensity.compact,
                  onPressed: onDuplicate,
                  icon: Icon(
                    Icons.copy_all_outlined,
                    size: 19,
                    color: AppColors.subtitle(context),
                  ),
                ),
              if (onDelete != null)
                IconButton(
                  tooltip: 'Delete template',
                  visualDensity: VisualDensity.compact,
                  onPressed: onDelete,
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    size: 19,
                    color: AppColors.danger700,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  String _statusLabel(String s) {
    if (s == 'pending') return 'in review';
    return s;
  }
}
