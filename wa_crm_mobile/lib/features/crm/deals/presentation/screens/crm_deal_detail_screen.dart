import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/crm/activities/presentation/widgets/crm_activity_modals.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/controllers/crm_deal_detail_controller.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/widgets/crm_deal_detail_cards.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/widgets/crm_deal_detail_sections.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/widgets/crm_deal_form_sheet.dart';
import 'package:wa_crm_mobile/features/crm/documents/data/crm_documents_repository.dart';
import 'package:wa_crm_mobile/features/crm/documents/presentation/widgets/crm_document_file_actions.dart';
import 'package:wa_crm_mobile/features/crm/documents/presentation/widgets/crm_document_modals.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmDealDetailScreen extends ConsumerWidget {
  final String dealId;

  const CrmDealDetailScreen({super.key, required this.dealId});

  String _formatDate(String? raw) {
    if (raw == null || raw.isEmpty) return '—';
    final dt = DateTime.tryParse(raw)?.toLocal();
    return dt == null ? raw : fullDateTime(dt);
  }

  Future<void> _openEdit(
    BuildContext context,
    WidgetRef ref,
    CrmDealDetailControllerState state,
  ) async {
    final deal = state.deal;
    final pipeline = state.pipeline;
    if (deal == null || pipeline == null) return;
    final ctrl = ref.read(crmDealDetailControllerProvider(dealId).notifier);
    await showAppBottomSheet<bool>(
      context,
      builder: (_) => CrmDealFormSheet(
        deal: deal,
        pipelines: [pipeline],
        initialPipelineId: pipeline.id,
        owners: state.owners,
        onUpdate: ctrl.updateDeal,
      ),
    );
  }

  Future<void> _assignOwner(
    BuildContext context,
    WidgetRef ref,
    CrmDealDetailControllerState state,
  ) async {
    final deal = state.deal;
    if (deal == null) return;
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Assign owner',
      selectedValue: deal.ownerId ?? '__unassigned__',
      options: [
        const AppSelectOption(
          value: '__unassigned__',
          label: 'Unassigned',
          icon: Icons.person_off_outlined,
        ),
        ...state.owners.map((o) => AppSelectOption(value: o.id, label: o.name)),
      ],
    );
    if (picked == null || !context.mounted) return;
    try {
      await ref
          .read(crmDealDetailControllerProvider(dealId).notifier)
          .assignOwner(picked == '__unassigned__' ? null : picked);
      if (context.mounted) showAppSnack(context, 'Owner updated');
    } catch (e) {
      if (context.mounted) {
        showAppSnack(context, apiErrorMessage(e), isError: true);
      }
    }
  }

  Future<void> _moveStage(
    BuildContext context,
    WidgetRef ref,
    CrmPipelineStage stage,
  ) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Move stage?',
      message: 'Move this deal to "${stage.name}"?',
      confirmLabel: 'Move',
      icon: Icons.swap_horiz_rounded,
    );
    if (!ok || !context.mounted) return;
    try {
      await ref
          .read(crmDealDetailControllerProvider(dealId).notifier)
          .moveStage(stage.id);
      if (context.mounted) showAppSnack(context, 'Stage updated');
    } catch (e) {
      if (context.mounted) {
        showAppSnack(context, apiErrorMessage(e), isError: true);
      }
    }
  }

  Future<void> _markWon(BuildContext context, WidgetRef ref) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Mark deal as Won?',
      message: 'This will close the deal as Won.',
      confirmLabel: 'Mark Won',
      icon: Icons.emoji_events_outlined,
    );
    if (!ok || !context.mounted) return;
    try {
      await ref.read(crmDealDetailControllerProvider(dealId).notifier).markWon();
      if (context.mounted) showAppSnack(context, 'Deal marked as Won');
    } catch (e) {
      if (context.mounted) {
        showAppSnack(context, apiErrorMessage(e), isError: true);
      }
    }
  }

  Future<void> _markLost(BuildContext context, WidgetRef ref) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Mark deal as Lost?',
      message: 'This will close the deal as Lost.',
      confirmLabel: 'Mark Lost',
      destructive: true,
      icon: Icons.cancel_outlined,
    );
    if (!ok || !context.mounted) return;
    try {
      await ref
          .read(crmDealDetailControllerProvider(dealId).notifier)
          .markLost();
      if (context.mounted) showAppSnack(context, 'Deal marked as Lost');
    } catch (e) {
      if (context.mounted) {
        showAppSnack(context, apiErrorMessage(e), isError: true);
      }
    }
  }

  Future<void> _deleteDeal(BuildContext context, WidgetRef ref) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete this deal?',
      message: 'This action cannot be undone.',
      confirmLabel: 'Delete',
      destructive: true,
      icon: Icons.delete_outline_rounded,
    );
    if (!ok || !context.mounted) return;
    try {
      await ref
          .read(crmDealDetailControllerProvider(dealId).notifier)
          .deleteDeal();
      if (context.mounted) {
        showAppSnack(context, 'Deal deleted');
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (context.mounted) {
        showAppSnack(context, apiErrorMessage(e), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!can(ref, 'lead.view')) {
      return Scaffold(
        appBar: AppBar(title: const Text('Deal Details')),
        body: const NoAccessView(moduleName: 'Deals'),
      );
    }

    final state = ref.watch(crmDealDetailControllerProvider(dealId));
    final controller =
        ref.read(crmDealDetailControllerProvider(dealId).notifier);
    final canEdit = can(ref, 'lead.edit');
    final canDelete = can(ref, 'lead.delete');

    return Scaffold(
      appBar: AppBar(
        title: Text(state.deal?.displayTitle ?? 'Deal Details'),
        actions: [
          if (state.deal != null && canEdit && state.pipeline != null)
            IconButton(
              tooltip: 'Edit deal',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => _openEdit(context, ref, state),
            ),
          if (state.deal != null && canDelete)
            IconButton(
              tooltip: 'Delete deal',
              icon: const Icon(
                Icons.delete_outline_rounded,
                color: AppColors.danger,
              ),
              onPressed: () => _deleteDeal(context, ref),
            ),
        ],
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
    CrmDealDetailControllerState state,
    CrmDealDetailController controller,
  ) {
    if (state.isLoading && state.deal == null) return const AppLoader();
    if (state.errorMessage != null && state.deal == null) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: controller.load,
      );
    }
    final deal = state.deal;
    if (deal == null) {
      return const AppEmptyState(
        icon: Icons.work_off_outlined,
        title: 'Deal not found',
      );
    }

    final canEdit = can(ref, 'lead.edit');
    final canAssign = can(ref, 'lead.assign');
    final canViewDocs = can(ref, 'crm_document.view');
    final isOpen = deal.status.toLowerCase() == 'open';

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      children: [
        // Contact Card
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AppAvatar(
                    name: deal.contactName ?? deal.displayTitle,
                    id: (deal.contactId ?? deal.id).hashCode,
                    radius: 22,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          deal.contactName ?? deal.displayTitle,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        if (deal.contactId != null &&
                            deal.contactId!.isNotEmpty)
                          Text(
                            'Contact #${deal.contactId}',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.subtitle(context),
                            ),
                          ),
                      ],
                    ),
                  ),
                  AppBadge.status(deal.status),
                ],
              ),
              if (deal.contactPhone != null &&
                  deal.contactPhone!.trim().isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.call_outlined, size: 18),
                        label: const Text('Call'),
                        onPressed: () => launchUrl(
                          Uri.parse('tel:${deal.contactPhone!.trim()}'),
                          mode: LaunchMode.externalApplication,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.accent(context),
                        ),
                        icon: const Icon(Icons.chat_outlined, size: 18),
                        label: const Text('WhatsApp'),
                        onPressed: () {
                          final digits = deal.contactPhone!
                              .replaceAll(RegExp(r'[^\d]'), '');
                          launchUrl(
                            Uri.parse('https://wa.me/$digits'),
                            mode: LaunchMode.externalApplication,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),

        // Quick Admin Actions (permission-gated)
        if ((canAssign) || (canEdit && isOpen)) ...[
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              if (canAssign)
                OutlinedButton.icon(
                  icon: const Icon(Icons.person_outline_rounded, size: 17),
                  label: const Text('Assign'),
                  onPressed: () => _assignOwner(context, ref, state),
                ),
              if (canEdit && isOpen) ...[
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.success,
                  ),
                  icon: const Icon(Icons.emoji_events_outlined, size: 17),
                  label: const Text('Won'),
                  onPressed: () => _markWon(context, ref),
                ),
                OutlinedButton.icon(
                  icon: const Icon(
                    Icons.cancel_outlined,
                    size: 17,
                    color: AppColors.danger,
                  ),
                  label: const Text(
                    'Lost',
                    style: TextStyle(color: AppColors.danger),
                  ),
                  onPressed: () => _markLost(context, ref),
                ),
              ],
            ],
          ),
        ],

        // Interactive Stage Stepper
        if (state.pipeline != null && state.pipeline!.stages.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          _sectionTitle(context, 'STAGE'),
          const SizedBox(height: AppSpacing.xs),
          CrmDealStageStepper(
            stages: state.pipeline!.stages,
            currentStageId: deal.stageId,
            canMove: canEdit && isOpen,
            onStageTap: (stage) => _moveStage(context, ref, stage),
          ),
        ],

        // Deal Summary
        const SizedBox(height: AppSpacing.lg),
        _sectionTitle(context, 'DEAL'),
        const SizedBox(height: AppSpacing.xs),
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppInfoRow('Value', CrmFormatters.formatPaise(deal.valuePaise)),
              AppInfoRow('Stage', deal.stageName ?? '—'),
              if (state.pipeline != null && deal.stageId != null)
                ...state.pipeline!.stages
                    .where((s) => s.id == deal.stageId)
                    .map((s) => AppInfoRow('Probability', '${s.probability}%')),
              AppInfoRow('Pipeline', deal.pipelineName ?? '—'),
              AppInfoRow('Owner', deal.ownerName ?? 'Unassigned'),
              AppInfoRow(
                'Source',
                deal.source == 'crm_lead'
                    ? 'Converted lead'
                    : (deal.source ?? '—'),
              ),
              AppInfoRow('Priority', (deal.priority ?? '—').toUpperCase()),
              AppInfoRow('Expected close', deal.expectedCloseDate ?? '—'),
              AppInfoRow('Next action', _formatDate(deal.nextFollowUpAt)),
              AppInfoRow('In stage since', _formatDate(deal.stageEnteredAt)),
              AppInfoRow('Created', _formatDate(deal.createdAt)),
              if (deal.lostReason != null && deal.lostReason!.isNotEmpty)
                AppInfoRow('Lost reason', deal.lostReason!),
            ],
          ),
        ),

        // Finance & Insurance Details (exact 4 web fields + any extra attributes)
        const SizedBox(height: AppSpacing.lg),
        _sectionTitle(context, 'FINANCE & INSURANCE DETAILS'),
        const SizedBox(height: AppSpacing.xs),
        CrmDealFinanceCard(attributes: deal.attributes),

        // Activity Logger
        if (canEdit) ...[
          const SizedBox(height: AppSpacing.lg),
          _sectionTitle(context, 'LOG ACTIVITY'),
          const SizedBox(height: AppSpacing.xs),
          CrmDealActivityLogger(
            isBusy: state.isMutating,
            onSubmit: (params) async {
              try {
                await controller.logActivity(params);
                if (context.mounted) showAppSnack(context, 'Activity logged');
              } catch (e) {
                if (context.mounted) {
                  showAppSnack(context, apiErrorMessage(e), isError: true);
                }
              }
            },
          ),
        ],

        // Meetings (permission-gated)
        if (can(ref, 'appointment.view') || can(ref, 'appointment.create')) ...[
          const SizedBox(height: AppSpacing.lg),
          CrmDealMeetingsCard(
            meetings: state.meetings,
            canBook: can(ref, 'appointment.create'),
            onBook: () => showAppBottomSheet<bool>(
              context,
              builder: (_) => BookMeetingSheet(
                leadId: dealId,
                onSubmit: (params) async {
                  await controller.bookMeeting(params);
                  if (context.mounted) showAppSnack(context, 'Meeting booked');
                },
              ),
            ),
          ),
        ],

        // Tasks
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Expanded(
              child: _sectionTitle(context, 'TASKS (${state.tasks.length})'),
            ),
            if (canEdit)
              TextButton.icon(
                icon: const Icon(Icons.add_rounded, size: 16),
                label: const Text('Add task'),
                onPressed: () => showAppBottomSheet<bool>(
                  context,
                  builder: (_) => CrmDealAddTaskSheet(
                    onSave: (params) async {
                      await controller.addTask(params);
                      if (context.mounted) showAppSnack(context, 'Task added');
                    },
                  ),
                ),
              ),
          ],
        ),
        AppCard(
          margin: EdgeInsets.zero,
          child: state.tasks.isEmpty
              ? Text(
                  'No tasks. Book the next follow-up so this deal does not go quiet.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.subtitle(context),
                  ),
                )
              : Column(
                  children: state.tasks
                      .map((t) => AppInfoRow(t.title, t.status.toUpperCase()))
                      .toList(),
                ),
        ),

        // Documents (permission-gated)
        if (canViewDocs) ...[
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: _sectionTitle(
                  context,
                  'DOCUMENTS (${state.documents.length})',
                ),
              ),
              if (can(ref, 'crm_document.upload'))
                TextButton.icon(
                  icon: const Icon(Icons.upload_file_rounded, size: 16),
                  label: const Text('Upload'),
                  onPressed: () async {
                    final uploaded = await showAppBottomSheet<bool>(
                      context,
                      builder: (_) => CrmDocumentFormSheet(
                        relatedLabel: deal.displayTitle,
                        shareLinkedLabel: 'Also show on the lead',
                        shareLinkedHelper:
                            'Appears on the lead this deal was converted from.',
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
                                  relatedType: 'deal',
                                  relatedId: dealId,
                                  shareLinked: shareLinked,
                                ),
                      ),
                    );
                    if (uploaded == true) {
                      await controller.load();
                    }
                  },
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppCard(
            margin: EdgeInsets.zero,
            child: state.documents.isEmpty
                ? Text(
                    'No documents yet.',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.subtitle(context),
                    ),
                  )
                : Column(
                    children: state.documents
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
                            subtitle:
                                d.category != null ? Text(d.category!) : null,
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
        ],

        // Timeline
        const SizedBox(height: AppSpacing.lg),
        _sectionTitle(context, 'TIMELINE (${state.activities.length})'),
        const SizedBox(height: AppSpacing.xs),
        CrmDealTimelineCard(activities: state.activities),
      ],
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
