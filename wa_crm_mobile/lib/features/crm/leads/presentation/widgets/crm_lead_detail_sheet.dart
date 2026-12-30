import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/screens/crm_deal_detail_screen.dart';
import 'package:wa_crm_mobile/features/crm/documents/data/crm_documents_repository.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';
import 'package:wa_crm_mobile/features/crm/documents/presentation/widgets/crm_document_file_actions.dart';
import 'package:wa_crm_mobile/features/crm/documents/presentation/widgets/crm_document_modals.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_params.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/controllers/crm_leads_controller.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Slide-up detail sheet for a CRM Lead (extracted to keep screen < 800 lines).
class CrmLeadDetailSheet extends ConsumerWidget {
  final CrmLead detail;
  final List<CrmDocumentItem> documents;
  final String sourceLabel;
  final VoidCallback onEdit;
  final VoidCallback onConvert;
  final VoidCallback onDelete;

  const CrmLeadDetailSheet({
    super.key,
    required this.detail,
    required this.documents,
    required this.sourceLabel,
    required this.onEdit,
    required this.onConvert,
    required this.onDelete,
  });

  String _formatDate(String? raw) {
    if (raw == null || raw.isEmpty) return '';
    final dt = DateTime.tryParse(raw)?.toLocal();
    return dt == null ? raw : fullDateTime(dt);
  }

  Future<void> _pickQuickFollowUp(BuildContext context, WidgetRef ref) async {
    final now = DateTime.now();
    final initial = (detail.nextFollowUpAt != null
            ? DateTime.tryParse(detail.nextFollowUpAt!)?.toLocal()
            : null) ??
        now.add(const Duration(days: 1));
    final date = await showDatePicker(
      context: context,
      initialDate: initial.isBefore(now) ? now : initial,
      firstDate: now,
      lastDate: DateTime(now.year + 3),
    );
    if (date == null || !context.mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null || !context.mounted) return;
    final picked = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();
    try {
      await ref.read(crmLeadsControllerProvider.notifier).updateLead(
            detail.id,
            UpdateCrmLeadParams.nextFollowUpOnly(
              picked.toUtc().toIso8601String(),
            ),
          );
      messenger.showSnackBar(
        const SnackBar(content: Text('Next follow-up updated')),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(apiErrorMessage(e))));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isConverted = detail.status.toLowerCase() == 'converted';
    final canEdit = can(ref, 'crm_lead.edit');
    final canDelete = can(ref, 'crm_lead.delete') && !isConverted;
    final canConvert =
        can(ref, 'crm_lead.convert') && can(ref, 'lead.create') && !isConverted;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.xl,
          AppSpacing.xxl,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AppSheetGrabber(),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  AppAvatar(
                    name: detail.name,
                    id: detail.id.hashCode,
                    radius: 22,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          detail.name,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        if (detail.reference != null)
                          Text(
                            detail.reference!,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.subtitle(context),
                            ),
                          ),
                      ],
                    ),
                  ),
                  AppBadge.status(detail.status),
                ],
              ),
              if ((detail.phone?.trim().isNotEmpty ?? false) ||
                  (detail.email?.trim().isNotEmpty ?? false)) ...[
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    if (detail.phone != null && detail.phone!.trim().isNotEmpty)
                      OutlinedButton.icon(
                        icon: const Icon(Icons.call_outlined, size: 17),
                        label: const Text('Call'),
                        onPressed: () => launchUrl(
                          Uri.parse('tel:${detail.phone!.trim()}'),
                          mode: LaunchMode.externalApplication,
                        ),
                      ),
                    if (detail.phone != null &&
                        detail.phone!.trim().isNotEmpty &&
                        !detail.phone!.contains('*'))
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.accent(context),
                        ),
                        icon: const Icon(Icons.chat_outlined, size: 17),
                        label: const Text('Open WhatsApp'),
                        onPressed: () {
                          final digits =
                              detail.phone!.replaceAll(RegExp(r'[^\d]'), '');
                          launchUrl(
                            Uri.parse('https://wa.me/$digits'),
                            mode: LaunchMode.externalApplication,
                          );
                        },
                      ),
                    if (detail.email != null && detail.email!.trim().isNotEmpty)
                      OutlinedButton.icon(
                        icon: const Icon(Icons.email_outlined, size: 17),
                        label: const Text('Email'),
                        onPressed: () => launchUrl(
                          Uri.parse('mailto:${detail.email!.trim()}'),
                          mode: LaunchMode.externalApplication,
                        ),
                      ),
                  ],
                ),
              ],
              if (isConverted &&
                  detail.convertedDealId != null &&
                  detail.convertedDealId!.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                AppCard(
                  margin: EdgeInsets.zero,
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => CrmDealDetailScreen(
                          dealId: detail.convertedDealId!,
                        ),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.success,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (detail.convertedAt != null &&
                                detail.convertedAt!.isNotEmpty)
                              Text(
                                'Converted ${_formatDate(detail.convertedAt)}',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: AppColors.subtitle(context),
                                ),
                              ),
                            Text(
                              [
                                'Open deal: ${detail.dealTitle ?? '#${detail.convertedDealId}'}',
                                if (detail.dealStatus != null &&
                                    detail.dealStatus!.isNotEmpty)
                                  detail.dealStatus!,
                              ].join(' · '),
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              _sectionTitle(context, 'OVERVIEW'),
              const SizedBox(height: AppSpacing.xs),
              AppCard(
                margin: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppInfoRow(
                      'Phone',
                      detail.phone?.isNotEmpty == true ? detail.phone! : '—',
                    ),
                    AppInfoRow(
                      'Email',
                      detail.email?.isNotEmpty == true ? detail.email! : '—',
                    ),
                    AppInfoRow(
                      'Company',
                      detail.company?.isNotEmpty == true
                          ? detail.company!
                          : '—',
                    ),
                    AppInfoRow(
                      'Industry',
                      detail.industry?.isNotEmpty == true
                          ? detail.industry!
                          : '—',
                    ),
                    AppInfoRow(
                      'Location',
                      detail.location?.isNotEmpty == true
                          ? detail.location!
                          : '—',
                    ),
                    AppInfoRow('Source', sourceLabel),
                    AppInfoRow(
                      'Owner',
                      detail.ownerName?.isNotEmpty == true
                          ? detail.ownerName!
                          : 'Unassigned',
                    ),
                    AppInfoRow(
                      'Created',
                      detail.createdAt?.isNotEmpty == true
                          ? _formatDate(detail.createdAt)
                          : '—',
                    ),
                    if (detail.estimatedValuePaise != null &&
                        detail.estimatedValuePaise! > 0)
                      AppInfoRow(
                        'Est. value',
                        CrmFormatters.formatPaise(detail.estimatedValuePaise),
                      ),
                    AppInfoRow(
                      'Next follow-up',
                      detail.nextFollowUpAt?.isNotEmpty == true
                          ? _formatDate(detail.nextFollowUpAt)
                          : 'None scheduled',
                    ),
                    if (!isConverted && canEdit)
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          icon: const Icon(Icons.schedule_rounded, size: 15),
                          label: Text(
                            detail.nextFollowUpAt?.isNotEmpty == true
                                ? 'Reschedule'
                                : 'Schedule follow-up',
                            style: const TextStyle(fontSize: 12),
                          ),
                          onPressed: () => _pickQuickFollowUp(context, ref),
                        ),
                      ),
                    if (detail.notes != null && detail.notes!.trim().isNotEmpty)
                      AppInfoRow('Notes', detail.notes!.trim()),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              _sectionTitle(context, 'LEAD SCORE'),
              const SizedBox(height: AppSpacing.xs),
              AppCard(
                margin: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${detail.score} of 100',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          detail.score >= 70
                              ? 'High potential'
                              : detail.score >= 40
                                  ? 'Medium potential'
                                  : 'Low potential',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.subtitle(context),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: (detail.score / 100).clamp(0.0, 1.0),
                        minHeight: 7,
                        color: AppColors.accent(context),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(child: _sectionTitle(context, 'DOCUMENTS')),
                  if (can(ref, 'crm_document.upload'))
                    TextButton.icon(
                      icon: const Icon(Icons.upload_file_rounded, size: 16),
                      label: const Text('Upload'),
                      onPressed: () async {
                        final uploaded = await showAppBottomSheet<bool>(
                          context,
                          builder: (_) => CrmDocumentFormSheet(
                            relatedLabel:
                                '${detail.reference != null ? '${detail.reference} · ' : ''}${detail.name}',
                            shareLinkedLabel: 'Also show on the deal',
                            shareLinkedHelper:
                                'Appears on the deal this lead is converted into, including a later conversion.',
                            onUpload: ({
                              required String filePath,
                              required String fileName,
                              String? name,
                              required String category,
                              String? description,
                              String? tags,
                              String? relatedType,
                              String? relatedId,
                              bool shareLinked = false,
                            }) =>
                                ref
                                    .read(crmDocumentsRepositoryProvider)
                                    .uploadDocument(
                                      filePath: filePath,
                                      fileName: fileName,
                                      name: name,
                                      category: category,
                                      description: description,
                                      tags: tags,
                                      relatedType: 'lead',
                                      relatedId: detail.id,
                                      shareLinked: shareLinked,
                                    ),
                          ),
                        );
                        if (uploaded == true && context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              AppCard(
                margin: EdgeInsets.zero,
                child: documents.isEmpty
                    ? Text(
                        'No documents yet.',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.subtitle(context),
                        ),
                      )
                    : Column(
                        children: documents
                            .map(
                              (d) => ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                onTap: () =>
                                    CrmDocumentFileActions.view(context, ref, d),
                                leading: const Icon(
                                  Icons.description_outlined,
                                  size: 18,
                                ),
                                title: Text(
                                  d.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                subtitle: d.category != null
                                    ? Text(d.category!)
                                    : null,
                                trailing: IconButton(
                                  tooltip: 'Download ${d.name}',
                                  visualDensity: VisualDensity.compact,
                                  icon: const Icon(
                                    Icons.download_outlined,
                                    size: 18,
                                  ),
                                  onPressed: () =>
                                      CrmDocumentFileActions.download(
                                    context,
                                    ref,
                                    d,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
              ),
              if (!isConverted && canEdit) ...[
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<String>(
                  initialValue: const [
                    'new',
                    'contacted',
                    'qualified',
                    'unqualified',
                  ].contains(detail.status)
                      ? detail.status
                      : 'new',
                  decoration: const InputDecoration(
                    labelText: 'Update status',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  items: const [
                    DropdownMenuItem(value: 'new', child: Text('New')),
                    DropdownMenuItem(
                      value: 'contacted',
                      child: Text('Contacted'),
                    ),
                    DropdownMenuItem(
                      value: 'qualified',
                      child: Text('Qualified'),
                    ),
                    DropdownMenuItem(
                      value: 'unqualified',
                      child: Text('Unqualified'),
                    ),
                  ],
                  onChanged: (newStatus) async {
                    if (newStatus == null || newStatus == detail.status) return;
                    final confirm = await showConfirmDialog(
                      context,
                      title: 'Change lead status?',
                      message:
                          'Update ${detail.reference ?? detail.name} status to "${newStatus[0].toUpperCase()}${newStatus.substring(1)}"?',
                      confirmLabel: 'Update',
                      icon: Icons.swap_horiz_rounded,
                    );
                    if (!confirm || !context.mounted) return;
                    final messenger = ScaffoldMessenger.of(context);
                    Navigator.of(context).pop();
                    try {
                      await ref
                          .read(crmLeadsControllerProvider.notifier)
                          .updateLead(
                            detail.id,
                            UpdateCrmLeadParams.statusOnly(newStatus),
                          );
                      messenger.showSnackBar(
                        const SnackBar(content: Text('Status updated')),
                      );
                    } catch (e) {
                      messenger.showSnackBar(
                        SnackBar(content: Text(apiErrorMessage(e))),
                      );
                    }
                  },
                ),
              ],
              if (canConvert || canEdit || canDelete) ...[
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    if (canConvert)
                      Expanded(
                        child: SizedBox(
                          height: 46,
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.accent(context),
                            ),
                            icon: const Icon(
                              Icons.swap_horiz_rounded,
                              size: 18,
                            ),
                            label: const Text('Convert'),
                            onPressed: () {
                              Navigator.of(context).pop();
                              onConvert();
                            },
                          ),
                        ),
                      ),
                    if (canConvert && canEdit)
                      const SizedBox(width: AppSpacing.sm),
                    if (canEdit)
                      Expanded(
                        child: SizedBox(
                          height: 46,
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.edit_outlined, size: 18),
                            label: Text(isConverted ? 'Edit notes' : 'Edit'),
                            onPressed: () {
                              Navigator.of(context).pop();
                              onEdit();
                            },
                          ),
                        ),
                      ),
                    if (canDelete) ...[
                      const SizedBox(width: AppSpacing.xs),
                      IconButton(
                        tooltip: 'Delete lead',
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          color: AppColors.danger,
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                          onDelete();
                        },
                      ),
                    ],
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String label) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.6,
        color: AppColors.subtitle(context),
      ),
    );
  }
}
