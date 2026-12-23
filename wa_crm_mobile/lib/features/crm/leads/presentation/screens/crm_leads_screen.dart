import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/debouncer.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/screens/crm_deal_detail_screen.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/controllers/crm_leads_controller.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/widgets/convert_lead_sheet.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/widgets/crm_lead_card.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/widgets/crm_lead_detail_sheet.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/widgets/crm_lead_form_sheet.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/widgets/crm_leads_filter_sheet.dart';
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
    ('all', 'All leads'),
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

  static const _fallbackSources = <String>[
    'whatsapp',
    'website_form',
    'facebook_ads',
    'instagram',
    'google_ads',
    'referral',
    'campaign',
    'walk_in',
    'phone',
    'email',
    'event',
    'import',
    'manual',
    'other',
    'chatbot',
    'ctwa_ad',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  String _formatDate(String? raw) {
    if (raw == null || raw.isEmpty) return '';
    final dt = DateTime.tryParse(raw)?.toLocal();
    return dt == null ? raw : fullDateTime(dt);
  }

  String _sourceLabel(String? raw) {
    if (raw == null || raw.isEmpty) return '—';
    if (raw == 'ctwa_ad') return 'WhatsApp ad';
    final cleaned = raw.replaceAll('_', ' ').trim();
    return cleaned.isEmpty
        ? '—'
        : cleaned[0].toUpperCase() + cleaned.substring(1);
  }

  Future<void> _openFilterSheet() async {
    final state = ref.read(crmLeadsControllerProvider);
    final controller = ref.read(crmLeadsControllerProvider.notifier);
    final sources = state.availableSources.isNotEmpty
        ? state.availableSources
        : _fallbackSources;

    final picked = await showAppBottomSheet<LeadsFilterSelection>(
      context,
      builder: (_) => CrmLeadsFilterSheet(
        initialSource: state.sourceFilter,
        initialOwnerId: state.ownerFilter,
        initialSort: state.sortBy,
        availableSources: sources,
        availableOwners: state.availableOwners,
        sortOptions: _sorts,
      ),
    );
    if (picked != null && mounted) {
      await controller.applyFilters(
        source: picked.source,
        ownerId: picked.ownerId,
        sort: picked.sort,
      );
    }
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

  Future<void> _openLeadActions(CrmLead lead) async {
    final isConverted = lead.status.toLowerCase() == 'converted';
    final canEdit = can(ref, 'crm_lead.edit');
    final canDelete = can(ref, 'crm_lead.delete') && !isConverted;
    final canConvert =
        can(ref, 'crm_lead.convert') && can(ref, 'lead.create') && !isConverted;
    final hasPhone = lead.phone != null && lead.phone!.trim().isNotEmpty;
    final canWhatsApp = hasPhone && !lead.phone!.contains('*');

    await showAppBottomSheet<void>(
      context,
      builder: (ctx) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AppSheetGrabber(),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  AppAvatar(name: lead.name, id: lead.id.hashCode, radius: 18),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      lead.reference != null
                          ? '${lead.name} (${lead.reference})'
                          : lead.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              ListTile(
                leading: const Icon(Icons.visibility_outlined),
                title: const Text('View details'),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _openLeadDetail(lead);
                },
              ),
              if (hasPhone)
                ListTile(
                  leading: const Icon(Icons.call_outlined),
                  title: const Text('Call'),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    launchUrl(
                      Uri.parse('tel:${lead.phone!.trim()}'),
                      mode: LaunchMode.externalApplication,
                    );
                  },
                ),
              if (canWhatsApp)
                ListTile(
                  leading: Icon(
                    Icons.chat_outlined,
                    color: AppColors.accent(ctx),
                  ),
                  title: const Text('Open WhatsApp'),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    final digits =
                        lead.phone!.replaceAll(RegExp(r'[^\d]'), '');
                    launchUrl(
                      Uri.parse('https://wa.me/$digits'),
                      mode: LaunchMode.externalApplication,
                    );
                  },
                ),
              if (canConvert)
                ListTile(
                  leading: const Icon(Icons.swap_horiz_rounded),
                  title: const Text('Convert to deal'),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _openConvertLead(lead);
                  },
                ),
              if (canEdit)
                ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(isConverted ? 'Edit notes' : 'Edit lead'),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _openEditLead(lead);
                  },
                ),
              if (canDelete)
                ListTile(
                  leading: const Icon(
                    Icons.delete_outline_rounded,
                    color: AppColors.danger,
                  ),
                  title: const Text(
                    'Delete lead',
                    style: TextStyle(color: AppColors.danger),
                  ),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _confirmDeleteLead(lead);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openLeadDetail(CrmLead lead) async {
    final controller = ref.read(crmLeadsControllerProvider.notifier);
    final results = await Future.wait([
      controller.fetchLeadDetail(lead.id),
      controller.fetchLeadDocuments(lead.id),
    ]);
    if (!mounted) return;
    final detail = (results[0] as CrmLead?) ?? lead;
    final docs = results[1] as List<CrmDocumentItem>;

    await showAppBottomSheet<void>(
      context,
      builder: (_) => CrmLeadDetailSheet(
        detail: detail,
        documents: docs,
        sourceLabel: _sourceLabel(detail.source),
        onEdit: () => _openEditLead(detail),
        onConvert: () => _openConvertLead(detail),
        onDelete: () => _confirmDeleteLead(detail),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!can(ref, 'crm_lead.view')) {
      return Scaffold(
        appBar: AppBar(title: const Text('Leads')),
        body: const NoAccessView(moduleName: 'Leads'),
      );
    }

    final state = ref.watch(crmLeadsControllerProvider);
    final controller = ref.read(crmLeadsControllerProvider.notifier);
    final filterCount = state.activeFilterCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Leads'),
        actions: [
          IconButton(
            tooltip: 'Filter & Sort',
            onPressed: _openFilterSheet,
            icon: Badge(
              isLabelVisible: filterCount > 0,
              label: Text('$filterCount'),
              child: Icon(
                Icons.tune_rounded,
                color: filterCount > 0 ? AppColors.accent(context) : null,
              ),
            ),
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
                    width: 136,
                    child: CrmKpiCard(
                      label: 'Total leads',
                      value: '${state.stats!.total}',
                      subtitle: '${state.stats!.createdThisMonth} new this month',
                      icon: Icons.people_outline_rounded,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 118,
                    child: CrmKpiCard(
                      label: 'New',
                      value: '${state.stats!.countFor('new')}',
                      icon: Icons.fiber_new_rounded,
                      color: AppColors.info,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 124,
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
                      subtitle: '${state.stats!.convertedThisMonth} this month',
                      icon: Icons.swap_horiz_rounded,
                      color: AppColors.success,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 132,
                    child: CrmKpiCard(
                      label: 'Won',
                      value: '${state.stats!.won}',
                      subtitle: 'Deals from leads',
                      icon: Icons.emoji_events_outlined,
                      color: AppColors.success,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 132,
                    child: CrmKpiCard(
                      label: 'Lost',
                      value: '${state.stats!.lost}',
                      subtitle: 'Deals from leads',
                      icon: Icons.cancel_outlined,
                      color: AppColors.danger,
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
      final hasFilter = state.hasAnyFilter;
      final canCreate = can(ref, 'crm_lead.create');
      return AppEmptyState(
        icon: Icons.person_search_outlined,
        title: hasFilter ? 'No leads match these filters.' : 'No leads yet',
        message: hasFilter
            ? 'Try adjusting your search or filter selections.'
            : 'Create your first lead to start tracking enquiries.',
        action: hasFilter
            ? OutlinedButton.icon(
                onPressed: () {
                  _searchController.clear();
                  controller.resetAllFilters();
                },
                icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
                label: const Text('Clear filters'),
              )
            : (canCreate
                ? FilledButton.icon(
                    onPressed: _openCreateLead,
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Create lead'),
                  )
                : null),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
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
        return CrmLeadCard(
          lead: lead,
          sourceLabel: _sourceLabel(lead.source),
          createdLabel: _formatDate(lead.createdAt),
          onTap: () => _openLeadDetail(lead),
          onMenuTap: () => _openLeadActions(lead),
        );
      },
    );
  }
}
