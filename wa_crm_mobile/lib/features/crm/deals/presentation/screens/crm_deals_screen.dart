import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/utils/debouncer.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/controllers/crm_deals_controller.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/screens/crm_deal_detail_screen.dart';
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

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(crmDealsControllerProvider);
    final controller = ref.read(crmDealsControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Deals'),
        actions: [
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
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                AppSpacing.xs,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: CrmKpiCard(
                      label: 'Open',
                      value: '${state.stats!.openCount}',
                      subtitle:
                          CrmFormatters.formatPaise(state.stats!.openValuePaise),
                      icon: Icons.work_outline_rounded,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: CrmKpiCard(
                      label: 'Won',
                      value: '${state.stats!.wonThisMonth}',
                      subtitle: '${state.stats!.overdueCount} overdue',
                      icon: Icons.emoji_events_outlined,
                      color: AppColors.success,
                    ),
                  ),
                ],
              ),
            ),
          if (!state.isBoardView) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.xs,
                AppSpacing.lg,
                AppSpacing.xs,
              ),
              child: AppInput(
                controller: _searchController,
                hint: 'Search deals...',
                prefixIcon: Icons.search_rounded,
                onChanged: (v) =>
                    _debouncer.run(() => controller.setSearchQuery(v)),
              ),
            ),
            SizedBox(
              height: 40,
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                scrollDirection: Axis.horizontal,
                children: ['open', 'won', 'lost', 'all'].map((s) {
                  return Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.sm),
                    child: ChoiceChip(
                      label: Text(s.toUpperCase()),
                      selected: state.statusFilter == s,
                      onSelected: (_) => controller.setStatusFilter(s),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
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
    CrmDealsState state,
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
        padding: const EdgeInsets.all(AppSpacing.lg),
        itemCount: state.columns.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
        itemBuilder: (ctx, i) {
          final col = state.columns[i];
          return SizedBox(
            width: 280,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppCard(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          col.stage.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      AppBadge(label: '${col.count}'),
                    ],
                  ),
                ),
                Expanded(
                  child: col.deals.isEmpty
                      ? Center(
                          child: Text(
                            'No deals',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: AppColors.subtitle(ctx),
                            ),
                          ),
                        )
                      : ListView.separated(
                          itemCount: col.deals.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: AppSpacing.sm),
                          itemBuilder: (_, j) => _DealCard(
                            deal: col.deals[j],
                            onTap: () => _openDeal(col.deals[j]),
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
      return const AppEmptyState(
        icon: Icons.work_off_outlined,
        title: 'No deals found',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: deals.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (_, i) => _DealCard(
        deal: deals[i],
        onTap: () => _openDeal(deals[i]),
      ),
    );
  }
}

class _DealCard extends StatelessWidget {
  final CrmDeal deal;
  final VoidCallback onTap;

  const _DealCard({required this.deal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: EdgeInsets.zero,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  deal.displayTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              AppBadge.status(deal.status),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            [
              if (deal.contactName != null && deal.contactName!.isNotEmpty)
                deal.contactName!,
              if (deal.stageName != null && deal.stageName!.isNotEmpty)
                deal.stageName!,
              CrmFormatters.formatPaise(deal.valuePaise),
            ].join(' • '),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.5,
              color: AppColors.subtitle(context),
            ),
          ),
        ],
      ),
    );
  }
}
