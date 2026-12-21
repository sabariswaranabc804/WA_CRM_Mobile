import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/debouncer.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/screens/crm_deal_detail_screen.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_params.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/controllers/crm_leads_controller.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/widgets/convert_lead_sheet.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/widgets/crm_lead_form_sheet.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_kpi_card.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmLeadsScreen extends ConsumerStatefulWidget {
  const CrmLeadsScreen({super.key});

  @override
  ConsumerState<CrmLeadsScreen> createState() => _CrmLeadsScreenState();
}

class _CrmLeadsScreenState extends ConsumerState<CrmLeadsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Debouncer _debouncer = Debouncer(kSearchDebounce);

  static const _statuses = <(String key, String label)>[
    ('all', 'All'),
    ('new', 'New'),
    ('contacted', 'Contacted'),
    ('qualified', 'Qualified'),
    ('unqualified', 'Unqualified'),
    ('converted', 'Converted'),
  ];

  static const _sorts = <(String key, String label)>[
    ('created_at', 'Newest first'),
    ('score', 'Highest score'),
    ('next_follow_up', 'Next follow-up'),
    ('value', 'Highest value'),
    ('name', 'Name A–Z'),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  Future<void> _openCreateLead() async {
    final created = await showAppBottomSheet<CrmLead>(
      context,
      builder: (_) => const CrmLeadFormSheet(),
    );
    if (created != null && mounted) {
      await _openLeadDetail(created);
    }
  }

  Future<void> _openEditLead(CrmLead lead) async {
    final updated = await showAppBottomSheet<CrmLead>(
      context,
      builder: (_) => CrmLeadFormSheet(lead: lead),
    );
    if (updated != null && mounted) {
      await _openLeadDetail(updated);
    }
  }

  Future<void> _openConvertLead(CrmLead lead) async {
    final dealId = await showAppBottomSheet<String>(
      context,
      builder: (_) => ConvertLeadSheet(lead: lead),
    );
    if (dealId != null && dealId.isNotEmpty && mounted) {
      await Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => CrmDealDetailScreen(dealId: dealId)),
      );
    }
  }

  Future<void> _confirmDeleteLead(CrmLead lead) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete this lead?',
      message:
          'Delete ${lead.reference ?? lead.name}? This action cannot be undone.',
      confirmLabel: 'Delete',
      destructive: true,
      icon: Icons.delete_outline_rounded,
    );
    if (!ok || !mounted) return;
    try {
      await ref.read(crmLeadsControllerProvider.notifier).deleteLead(lead.id);
      if (!mounted) return;
      showAppSnack(context, 'Lead deleted');
    } catch (e) {
      if (!mounted) return;
      showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  Future<void> _openLeadDetail(CrmLead lead) async {
    final fresh = await ref
        .read(crmLeadsControllerProvider.notifier)
        .fetchLeadDetail(lead.id);
    if (!mounted) return;
    final detail = fresh ?? lead;
    final isConverted = detail.status.toLowerCase() == 'converted';
    final canEdit = can(ref, 'crm_lead.edit');
    final canDelete = can(ref, 'crm_lead.delete') && !isConverted;
    final canConvert =
        can(ref, 'crm_lead.convert') && can(ref, 'lead.create') && !isConverted;

    await showAppBottomSheet<void>(
      context,
      builder: (ctx) => Padding(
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
                              color: AppColors.subtitle(ctx),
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
                          backgroundColor: AppColors.accent(ctx),
                        ),
                        icon: const Icon(Icons.chat_outlined, size: 17),
                        label: const Text('WhatsApp'),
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
                    Navigator.of(ctx).pop();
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
                      Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.success,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          'Open deal: ${detail.dealTitle ?? '#${detail.convertedDealId}'}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              AppCard(
                margin: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (detail.phone != null && detail.phone!.isNotEmpty)
                      AppInfoRow('Phone', detail.phone!),
                    if (detail.email != null && detail.email!.isNotEmpty)
                      AppInfoRow('Email', detail.email!),
                    if (detail.company != null && detail.company!.isNotEmpty)
                      AppInfoRow('Company', detail.company!),
                    if (detail.source != null && detail.source!.isNotEmpty)
                      AppInfoRow('Source', detail.source!),
                    if (detail.ownerName != null && detail.ownerName!.isNotEmpty)
                      AppInfoRow('Owner', detail.ownerName!),
                    AppInfoRow('Lead score', '${detail.score}/100'),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: (detail.score / 100).clamp(0.0, 1.0),
                          minHeight: 6,
                          color: AppColors.accent(ctx),
                        ),
                      ),
                    ),
                    if (detail.nextFollowUpAt != null &&
                        detail.nextFollowUpAt!.isNotEmpty)
                      AppInfoRow('Follow-up', detail.nextFollowUpAt!),
                    if (detail.estimatedValuePaise != null &&
                        detail.estimatedValuePaise! > 0)
                      AppInfoRow(
                        'Est. value',
                        CrmFormatters.formatPaise(detail.estimatedValuePaise),
                      ),
                    if (detail.industry != null && detail.industry!.isNotEmpty)
                      AppInfoRow('Industry', detail.industry!),
                    if (detail.location != null && detail.location!.isNotEmpty)
                      AppInfoRow('Location', detail.location!),
                    if (detail.notes != null && detail.notes!.trim().isNotEmpty)
                      AppInfoRow('Notes', detail.notes!.trim()),
                  ],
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
                    Navigator.of(ctx).pop();
                    try {
                      await ref
                          .read(crmLeadsControllerProvider.notifier)
                          .updateLead(
                            detail.id,
                            UpdateCrmLeadParams.statusOnly(newStatus),
                          );
                      if (!mounted) return;
                      showAppSnack(context, 'Status updated');
                    } catch (e) {
                      if (!mounted) return;
                      showAppSnack(context, apiErrorMessage(e), isError: true);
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
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.accent(ctx),
                          ),
                          icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                          label: const Text('Convert'),
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            _openConvertLead(detail);
                          },
                        ),
                      ),
                    if (canConvert && canEdit)
                      const SizedBox(width: AppSpacing.sm),
                    if (canEdit)
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.edit_outlined, size: 18),
                          label: Text(isConverted ? 'Edit notes' : 'Edit'),
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            _openEditLead(detail);
                          },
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
                          Navigator.of(ctx).pop();
                          _confirmDeleteLead(detail);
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

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(crmLeadsControllerProvider);
    final controller = ref.read(crmLeadsControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Leads'),
        actions: [
          if (state.availableSources.isNotEmpty)
            IconButton(
              icon: Icon(
                Icons.filter_list_rounded,
                color: state.sourceFilter != null
                    ? AppColors.accent(context)
                    : null,
              ),
              tooltip: 'Filter by source',
              onPressed: () async {
                final picked = await showAppSelectSheet<String>(
                  context,
                  title: 'Filter by source',
                  selectedValue: state.sourceFilter ?? '__all__',
                  options: [
                    const AppSelectOption(
                      value: '__all__',
                      label: 'All sources',
                      icon: Icons.all_inclusive_rounded,
                    ),
                    ...state.availableSources.map(
                      (src) => AppSelectOption(
                        value: src,
                        label: src.replaceAll('_', ' '),
                      ),
                    ),
                  ],
                );
                if (picked != null) {
                  controller.setSourceFilter(
                    picked == '__all__' ? null : picked,
                  );
                }
              },
            ),
          IconButton(
            icon: const Icon(Icons.sort_rounded),
            tooltip: 'Sort leads',
            onPressed: () async {
              final picked = await showAppSelectSheet<String>(
                context,
                title: 'Sort leads',
                selectedValue: state.sortBy,
                options: _sorts
                    .map((s) => AppSelectOption(value: s.$1, label: s.$2))
                    .toList(),
              );
              if (picked != null) controller.setSortBy(picked);
            },
          ),
        ],
      ),
      floatingActionButton: PermissionGate(
        permission: 'crm_lead.create',
        child: FloatingActionButton.extended(
          onPressed: _openCreateLead,
          icon: const Icon(Icons.add_rounded),
          label: const Text('Create lead'),
        ),
      ),
      body: Column(
        children: [
          if (state.stats != null)
            SizedBox(
              height: 128,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.sm,
                  AppSpacing.lg,
                  AppSpacing.xs,
                ),
                children: [
                  SizedBox(
                    width: 132,
                    child: CrmKpiCard(
                      label: 'Total',
                      value: '${state.stats!.total}',
                      subtitle: '+${state.stats!.createdThisMonth} mo',
                      icon: Icons.people_outline_rounded,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 120,
                    child: CrmKpiCard(
                      label: 'New',
                      value: '${state.stats!.countFor('new')}',
                      icon: Icons.fiber_new_rounded,
                      color: AppColors.info,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 128,
                    child: CrmKpiCard(
                      label: 'Qualified',
                      value: '${state.stats!.countFor('qualified')}',
                      icon: Icons.verified_outlined,
                      color: AppColors.warning,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 132,
                    child: CrmKpiCard(
                      label: 'Converted',
                      value: '${state.stats!.countFor('converted')}',
                      subtitle: '${state.stats!.won} won • ${state.stats!.lost} lost',
                      icon: Icons.swap_horiz_rounded,
                      color: AppColors.success,
                    ),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.xs,
            ),
            child: AppInput(
              controller: _searchController,
              hint: 'Search name, phone, email, company…',
              prefixIcon: Icons.search_rounded,
              onChanged: (v) =>
                  _debouncer.run(() => controller.setSearchQuery(v)),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              scrollDirection: Axis.horizontal,
              itemCount: _statuses.length,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (ctx, i) {
                final (key, label) = _statuses[i];
                final count = key == 'all'
                    ? state.stats?.total
                    : state.stats?.countFor(key);
                final selected = state.statusFilter == key;
                return ChoiceChip(
                  label: Text(count == null ? label : '$label ($count)'),
                  selected: selected,
                  onSelected: (_) => controller.setStatusFilter(key),
                );
              },
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.loadAll,
              child: _buildList(context, state, controller),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    CrmLeadsControllerState state,
    CrmLeadsController controller,
  ) {
    if (state.isLoading && state.leads.isEmpty) {
      return const AppLoader();
    }
    if (state.errorMessage != null && state.leads.isEmpty) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: controller.loadAll,
      );
    }
    if (state.leads.isEmpty) {
      return const AppEmptyState(
        icon: Icons.person_search_outlined,
        title: 'No leads found',
        message: 'Leads matching your filters will appear here.',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        96,
      ),
      itemCount: state.leads.length + (state.hasMore ? 1 : 0),
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (ctx, i) {
        if (i >= state.leads.length) {
          controller.loadMore();
          return AppLoader.footer();
        }
        final lead = state.leads[i];
        return AppCard(
          margin: EdgeInsets.zero,
          onTap: () => _openLeadDetail(lead),
          child: Row(
            children: [
              AppAvatar(name: lead.name, id: lead.id.hashCode, radius: 22),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            lead.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        AppBadge.status(lead.status),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      [
                        if (lead.reference != null) lead.reference!,
                        if (lead.phone != null && lead.phone!.isNotEmpty)
                          lead.phone!,
                        if (lead.company != null && lead.company!.isNotEmpty)
                          lead.company!,
                      ].join(' • '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: AppColors.subtitle(ctx),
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
}
