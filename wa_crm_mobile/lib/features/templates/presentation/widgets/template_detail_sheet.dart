import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/features/templates/presentation/widgets/whatsapp_template_preview.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

enum TemplateDetailAction { edit, submit, checkStatus, duplicate, delete }

Future<TemplateDetailAction?> showTemplateDetailSheet(
  BuildContext context, {
  required MessageTemplate template,
}) {
  return showModalBottomSheet<TemplateDetailAction>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface(context),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
    ),
    builder: (ctx) {
      final hasRejection =
          template.isRejected &&
          (template.rejectionReason ?? '').trim().isNotEmpty &&
          template.rejectionReason!.trim().toUpperCase() != 'NONE';
      final params = template.parameterEntries;

      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        minChildSize: 0.5,
        maxChildSize: 0.94,
        builder: (sheetCtx, scrollController) => Column(
          children: [
            const SizedBox(height: AppSpacing.sm),
            Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border(sheetCtx),
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          template.name,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${template.channel.toUpperCase()} • ${template.language.toUpperCase()}${template.category.isNotEmpty ? ' • ${template.category}' : ''} • ID #${template.id}',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.subtitle(sheetCtx),
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppBadge.status(
                    template.normalizedStatus == 'pending'
                        ? 'in review'
                        : template.normalizedStatus,
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: AppColors.border(sheetCtx)),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  if (hasRejection) ...[
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      margin: const EdgeInsets.only(bottom: AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppColors.danger50,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(color: AppColors.danger200),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline, color: AppColors.danger700),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              'Meta Rejection Reason: ${template.rejectionReason}',
                              style: TextStyle(
                                color: AppColors.danger700,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  WhatsAppTemplatePreview(
                    template: template,
                    initiallyExpandedParams: params.isNotEmpty,
                  ),

                  const SizedBox(height: AppSpacing.lg),
                  AppCard(
                    margin: EdgeInsets.zero,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Template Metadata',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        _MetaRow('Channel', template.channel.toUpperCase()),
                        if (template.category.isNotEmpty)
                          _MetaRow('Category', template.category.toUpperCase()),
                        _MetaRow('Language', template.language.toUpperCase()),
                        if (template.externalTemplateId != null)
                          _MetaRow(
                            'Meta Template ID',
                            template.externalTemplateId!,
                          ),
                        if (template.effectiveHeaderType != null)
                          _MetaRow(
                            'Header Type',
                            template.effectiveHeaderType!,
                          ),
                        _MetaRow('Parameters', '${params.length}'),
                        _MetaRow(
                          'Buttons',
                          '${template.effectiveButtons.length}',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Bottom Actions Bar
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                AppSpacing.lg,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface(sheetCtx),
                border: Border(
                  top: BorderSide(color: AppColors.border(sheetCtx)),
                ),
              ),
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  if (template.canSubmit)
                    FilledButton.icon(
                      onPressed: () =>
                          Navigator.pop(sheetCtx, TemplateDetailAction.submit),
                      icon: const Icon(Icons.send_rounded, size: 16),
                      label: const Text('Submit for review'),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.accent(sheetCtx),
                      ),
                    ),
                  if (template.canCheckStatus)
                    OutlinedButton.icon(
                      onPressed: () => Navigator.pop(
                        sheetCtx,
                        TemplateDetailAction.checkStatus,
                      ),
                      icon: const Icon(Icons.sync_rounded, size: 16),
                      label: const Text('Check review status'),
                    ),
                  if (template.canEdit)
                    OutlinedButton.icon(
                      onPressed: () =>
                          Navigator.pop(sheetCtx, TemplateDetailAction.edit),
                      icon: const Icon(Icons.edit_outlined, size: 16),
                      label: const Text('Edit'),
                    ),
                  OutlinedButton.icon(
                    onPressed: () =>
                        Navigator.pop(sheetCtx, TemplateDetailAction.duplicate),
                    icon: const Icon(Icons.copy_all_outlined, size: 16),
                    label: const Text('Duplicate'),
                  ),
                  PermissionGate(
                            permission: 'template.delete',

                    child: OutlinedButton.icon(
                      onPressed: () =>
                          Navigator.pop(sheetCtx, TemplateDetailAction.delete),
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        size: 16,
                        color: AppColors.danger700,
                      ),
                      label: Text(
                        'Delete',
                        style: TextStyle(color: AppColors.danger700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _MetaRow extends StatelessWidget {
  final String label;
  final String value;

  const _MetaRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              color: AppColors.subtitle(context),
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
