import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/debouncer.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_params.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/controllers/crm_deals_controller.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/screens/crm_deal_detail_screen.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/widgets/crm_deal_card.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/widgets/crm_deal_form_sheet.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/widgets/crm_deals_filter_sheet.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_kpi_card.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmDealsScreen extends ConsumerStatefulWidget {
  const CrmDealsScreen({super.key});

  @override
  ConsumerState<CrmDealsScreen> createState() => _CrmDealsScreenState();
}

class _CrmDealsScreenState extends ConsumerState<CrmDealsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Debouncer _debouncer = Debouncer(kSearchDebounce);

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  void _openDeal(CrmDeal deal) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => CrmDealDetailScreen(dealId: deal.id)),
    );
  }

  Future<void> _openCreateDeal() async {
    final state = ref.read(crmDealsControllerProvider);
    final controller = ref.read(crmDealsControllerProvider.notifier);
    if (state.pipelines.isEmpty) {
      showAppSnack(context, 'Create a pipeline first to add deals.');
      return;
    }
    await showAppBottomSheet<bool>(
      context,
      builder: (_) => CrmDealFormSheet(
        pipelines: state.pipelines,
        initialPipelineId: state.selectedPipelineId,
        owners: state.owners,
        onCreate: controller.createDeal,
      ),
    );
  }

  Future<void> _openEditDeal(CrmDeal deal) async {
    final state = ref.read(crmDealsControllerProvider);
    final controller = ref.read(crmDealsControllerProvider.notifier);
    await showAppBottomSheet<bool>(
      context,
      builder: (_) => CrmDealFormSheet(
        deal: deal,
        pipelines: state.pipelines,
        initialPipelineId: deal.pipelineId ?? state.selectedPipelineId,
        owners: state.owners,
        onUpdate: (params) => controller.updateDeal(deal.id, params),
      ),
    );
  }

  Future<void> _assignOwner(CrmDeal deal) async {
    final state = ref.read(crmDealsControllerProvider);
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
    if (picked == null || !mounted) return;
    try {
      await ref.read(crmDealsControllerProvider.notifier).updateDeal(
            deal.id,
            UpdateCrmDealParams.assignOwner(
              picked == '__unassigned__' ? null : picked,
            ),
          );
      if (mounted) showAppSnack(context, 'Owner updated');
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  Future<void> _confirmMarkWon(CrmDeal deal) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Mark deal as Won?',
      message: 'Mark "${deal.displayTitle}" as Won?',
      confirmLabel: 'Mark Won',
      icon: Icons.emoji_events_outlined,
    );
    if (!ok || !mounted) return;
    try {
      await ref
          .read(crmDealsControllerProvider.notifier)
          .updateDeal(deal.id, UpdateCrmDealParams.markWon());
      if (mounted) showAppSnack(context, 'Deal marked as Won');
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  Future<void> _confirmMarkLost(CrmDeal deal) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Mark deal as Lost?',
      message: 'Mark "${deal.displayTitle}" as Lost?',
      confirmLabel: 'Mark Lost',
      destructive: true,
      icon: Icons.cancel_outlined,
    );
    if (!ok || !mounted) return;
    try {
      await ref
          .read(crmDealsControllerProvider.notifier)
          .updateDeal(deal.id, UpdateCrmDealParams.markLost());
      if (mounted) showAppSnack(context, 'Deal marked as Lost');
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  Future<void> _confirmDeleteDeal(CrmDeal deal) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete this deal?',
      message: 'Delete "${deal.displayTitle}"? This action cannot be undone.',
      confirmLabel: 'Delete',
      destructive: true,
      icon: Icons.delete_outline_rounded,
    );
    if (!ok || !mounted) return;
    try {
      await ref.read(crmDealsControllerProvider.notifier).deleteDeal(deal.id);
      if (mounted) showAppSnack(context, 'Deal deleted');
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  Future<void> _openFilterSheet() async {
    final state = ref.read(crmDealsControllerProvider);
    final controller = ref.read(crmDealsControllerProvider.notifier);
    final picked = await showAppBottomSheet<DealsFilterSelection>(
      context,
      builder: (_) => CrmDealsFilterSheet(
        initialStatus: state.statusFilter,
        initialOwnerId: state.ownerFilter,
        initialSource: state.sourceFilter,
        initialPriority: state.priorityFilter,
        owners: state.owners,
      ),
    );
    if (picked != null && mounted) {
      await controller.applyFilters(
        status: picked.status,
        ownerId: picked.ownerId,
        source: picked.source,
        priority: picked.priority,
      );
    }
  }

  Future<void> _openDealActions(CrmDeal deal) async {
    final hasPhone =
        deal.contactPhone != null && deal.contactPhone!.trim().isNotEmpty;
    final canWhatsApp = hasPhone && !deal.contactPhone!.contains('*');
    final canEdit = can(ref, 'lead.edit');
    final canAssign = can(ref, 'lead.assign');
    final canDelete = can(ref, 'lead.delete');
    final isOpen = deal.status.toLowerCase() == 'open';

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
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AppSheetGrabber(),
                const SizedBox(height: AppSpacing.md),
                Text(
                  deal.displayTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                ListTile(
                  leading: const Icon(Icons.visibility_outlined),
                  title: const Text('View deal details'),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _openDeal(deal);
                  },
                ),
                if (hasPhone)
                  ListTile(
                    leading: const Icon(Icons.call_outlined),
                    title: const Text('Call contact'),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      launchUrl(
                        Uri.parse('tel:${deal.contactPhone!.trim()}'),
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
                          deal.contactPhone!.replaceAll(RegExp(r'[^\d]'), '');
                      launchUrl(
                        Uri.parse('https://wa.me/$digits'),
                        mode: LaunchMode.externalApplication,
                      );
                    },
                  ),
                if (canEdit)
                  ListTile(
                    leading: const Icon(Icons.edit_outlined),
                    title: const Text('Edit deal'),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      _openEditDeal(deal);
                    },
                  ),
                if (canAssign)
                  ListTile(
                    leading: const Icon(Icons.person_outline_rounded),
                    title: const Text('Assign owner'),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      _assignOwner(deal);
                    },
                  ),
                if (canEdit && isOpen) ...[
                  ListTile(
                    leading: const Icon(
                      Icons.emoji_events_outlined,
                      color: AppColors.success,
                    ),
                    title: const Text('Mark Won'),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      _confirmMarkWon(deal);
                    },
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.cancel_outlined,
                      color: AppColors.warning,
                    ),
                    title: const Text('Mark Lost'),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      _confirmMarkLost(deal);
                    },
                  ),
                ],
                if (canDelete)
                  ListTile(
                    leading: const Icon(
                      Icons.delete_outline_rounded,
                      color: AppColors.danger,
                    ),
                    title: const Text(
                      'Delete deal',
                      style: TextStyle(color: AppColors.danger),
                    ),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      _confirmDeleteDeal(deal);
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!can(ref, 'lead.view')) {
      return Scaffold(
        appBar: AppBar(title: const Text('Deals')),
        body: const NoAccessView(moduleName: 'Deals'),
      );
    }

    final state = ref.watch(crmDealsControllerProvider);
    final controller = ref.read(crmDealsControllerProvider.notifier);
    final filterCount = state.activeFilterCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Deals'),
        actions: [
          IconButton(
            tooltip: 'Filter deals',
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
          IconButton(
            tooltip: state.isBoardView ? 'List view' : 'Board view',
            icon: Icon(
              state.isBoardView
                  ? Icons.view_list_rounded
                  : Icons.view_kanban_outlined,
            ),
            onPressed: () => controller.toggleView(!state.isBoardView),
          ),
        ],
      ),
      floatingActionButton: PermissionGate(
        permission: 'lead.create',
        child: FloatingActionButton.extended(
          onPressed: _openCreateDeal,
          icon: const Icon(Icons.add_rounded),
          label: const Text('New deal'),
        ),
      ),
      body: Column(
        children: [
          if (state.pipelines.length > 1)
            SizedBox(
              height: 44,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                scrollDirection: Axis.horizontal,
                itemCount: state.pipelines.length,
                separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
                itemBuilder: (ctx, i) {
                  final p = state.pipelines[i];
                  return ChoiceChip(
                    label: Text(p.name),
                    selected: p.id == state.selectedPipelineId,
                    onSelected: (_) => controller.selectPipeline(p.id),
                  );
                },
              ),
            ),
          if (state.stats != null)
            SizedBox(
              height: 120,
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
                      label: 'Open deals',
                      value: '${state.stats!.openCount}',
                      icon: Icons.work_outline_rounded,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 138,
                    child: CrmKpiCard(
                      label: 'Won this month',
                      value: '${state.stats!.wonThisMonth}',
                      icon: Icons.emoji_events_outlined,
                      color: AppColors.success,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 142,
                    child: CrmKpiCard(
                      label: 'Value in play',
                      value: CrmFormatters.formatPaise(
                        state.stats!.openValuePaise,
                      ),
                      icon: Icons.currency_rupee_rounded,
                      color: AppColors.info,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 142,
                    child: CrmKpiCard(
                      label: 'Overdue',
                      value: '${state.stats!.overdueCount}',
                      icon: Icons.schedule_rounded,
                      color: AppColors.danger,
                    ),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.xs,
              AppSpacing.lg,
              AppSpacing.xs,
            ),
            child: AppInput(
              controller: _searchController,
              hint: 'Search by name, phone or title…',
              prefixIcon: Icons.search_rounded,
              onChanged: (v) =>
                  _debouncer.run(() => controller.setSearchQuery(v)),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => state.selectedPipelineId == null
                  ? controller.loadInitial()
                  : controller.loadPipelineData(state.selectedPipelineId!),
              child: _buildBody(context, state, controller),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    CrmDealsControllerState state,
    CrmDealsController controller,
  ) {
    if (state.isLoading && state.columns.isEmpty && state.listDeals.isEmpty) {
      return const AppLoader();
    }
    if (state.errorMessage != null &&
        state.columns.isEmpty &&
        state.listDeals.isEmpty) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: controller.loadInitial,
      );
    }

    if (state.isBoardView) {
      if (state.columns.isEmpty) {
        return const AppEmptyState(
          icon: Icons.view_kanban_outlined,
          title: 'No pipeline stages',
        );
      }
      return ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          96,
        ),
        itemCount: state.columns.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
        itemBuilder: (ctx, i) {
          final col = state.columns[i];
          final filtered = col.deals.where(state.matchesFilters).toList();
          return SizedBox(
            width: 288,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppCard(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              col.stage.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          AppBadge(label: '${filtered.length}'),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        [
                          CrmFormatters.formatPaise(col.valuePaise),
                          if (col.stage.slaHours != null)
                            'SLA ${col.stage.slaHours}h',
                        ].join(' · '),
                        style: TextStyle(
                          fontSize: 11.5,
                          color: AppColors.subtitle(ctx),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: filtered.isEmpty
                      ? Center(
                          child: Text(
                            'Nothing in this stage',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: AppColors.subtitle(ctx),
                            ),
                          ),
                        )
                      : ListView.separated(
                          itemCount: filtered.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: AppSpacing.sm),
                          itemBuilder: (_, j) => CrmDealCard(
                            deal: filtered[j],
                            onTap: () => _openDeal(filtered[j]),
                            onMenuTap: () => _openDealActions(filtered[j]),
                          ),
                        ),
                ),
              ],
            ),
          );
        },
      );
    }

    final deals = state.filteredListDeals;
    if (deals.isEmpty) {
      final canCreate = can(ref, 'lead.create');
      return AppEmptyState(
        icon: Icons.work_off_outlined,
        title: state.hasAnyFilter
            ? 'No deals match these filters.'
            : 'No deals yet',
        action: state.hasAnyFilter
            ? OutlinedButton.icon(
                onPressed: () {
                  _searchController.clear();
                  controller.resetFilters();
                },
                icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
                label: const Text('Clear filters'),
              )
            : (canCreate
                ? FilledButton.icon(
                    onPressed: _openCreateDeal,
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('New deal'),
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
      itemCount: deals.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (_, i) => CrmDealCard(
        deal: deals[i],
        onTap: () => _openDeal(deals[i]),
        onMenuTap: () => _openDealActions(deals[i]),
      ),
    );
  }
}
