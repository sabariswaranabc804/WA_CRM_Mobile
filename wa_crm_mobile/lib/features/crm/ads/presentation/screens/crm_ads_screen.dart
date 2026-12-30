import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/debouncer.dart';
import 'package:wa_crm_mobile/features/crm/ads/domain/models/crm_ads_model.dart';
import 'package:wa_crm_mobile/features/crm/ads/presentation/controllers/crm_ads_controller.dart';
import 'package:wa_crm_mobile/features/crm/ads/presentation/widgets/crm_ad_campaign_form_sheet.dart';
import 'package:wa_crm_mobile/features/crm/ads/presentation/widgets/crm_ad_spend_sheet.dart';
import 'package:wa_crm_mobile/features/crm/ads/presentation/widgets/crm_ads_filter_sheet.dart';
import 'package:wa_crm_mobile/features/crm/ads/presentation/widgets/crm_ads_tabs.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

export 'package:wa_crm_mobile/features/crm/ads/domain/models/crm_ads_model.dart';

class CrmAdsScreen extends ConsumerStatefulWidget {
  const CrmAdsScreen({super.key});

  @override
  ConsumerState<CrmAdsScreen> createState() => _CrmAdsScreenState();
}

class _CrmAdsScreenState extends ConsumerState<CrmAdsScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final Debouncer _debouncer = Debouncer(kSearchDebounce);
  late final TabController _tabController;
  int _tabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (_tabController.index != _tabIndex) {
        setState(() => _tabIndex = _tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  Future<void> _openConversationFilters() async {
    final state = ref.read(crmAdsControllerProvider);
    final controller = ref.read(crmAdsControllerProvider.notifier);
    final picked = await showAppBottomSheet<AdsConversationsFilterSelection>(
      context,
      builder: (_) => CrmAdsConversationsFilterSheet(
        initialLeadStatus: state.leadStatusFilter,
        initialCampaignId: state.campaignFilter,
        campaigns: state.campaigns,
      ),
    );
    if (picked != null && mounted) {
      await controller.applyConversationFilters(
        leadStatus: picked.leadStatus,
        campaignId: picked.campaignId,
      );
    }
  }

  Future<void> _openCreateCampaign() async {
    final controller = ref.read(crmAdsControllerProvider.notifier);
    await showAppBottomSheet<bool>(
      context,
      builder: (_) => CrmAdCampaignFormSheet(
        onSubmit: controller.createCampaign,
      ),
    );
  }

  Future<void> _openRecordSpend() async {
    final state = ref.read(crmAdsControllerProvider);
    final controller = ref.read(crmAdsControllerProvider.notifier);
    await showAppBottomSheet<bool>(
      context,
      builder: (_) => CrmAdSpendSheet(
        campaigns: state.campaigns,
        onSubmit: controller.recordSpend,
      ),
    );
  }

  Future<void> _confirmDeleteCampaign(CrmAdCampaign campaign) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete campaign?',
      message: 'Remove "${campaign.name}" from ad tracking?',
      confirmLabel: 'Delete',
      destructive: true,
      icon: Icons.delete_outline_rounded,
    );
    if (!ok || !mounted) return;
    try {
      await ref
          .read(crmAdsControllerProvider.notifier)
          .deleteCampaign(campaign.id);
      if (mounted) showAppSnack(context, 'Campaign deleted');
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  Future<void> _pickDateRange(int currentDays) async {
    final picked = await showAppSelectSheet<int>(
      context,
      title: 'Select date range',
      selectedValue: currentDays,
      options: const [
        AppSelectOption(value: 7, label: 'Last 7 days'),
        AppSelectOption(value: 30, label: 'Last 30 days'),
        AppSelectOption(value: 90, label: 'Last 90 days'),
        AppSelectOption(value: 365, label: 'Last 12 months'),
      ],
    );
    if (picked != null && mounted) {
      await ref.read(crmAdsControllerProvider.notifier).setDays(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!can(ref, 'ads.view')) {
      return Scaffold(
        appBar: AppBar(title: const Text('Ads')),
        body: const NoAccessView(moduleName: 'Ads'),
      );
    }

    final state = ref.watch(crmAdsControllerProvider);
    final controller = ref.read(crmAdsControllerProvider.notifier);
    final canManage = can(ref, 'ads.manage');

    final filterCount = state.activeConvFilterCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ads'),
        actions: [
          if (_tabIndex == 1)
            IconButton(
              tooltip: 'Filter conversations',
              onPressed: _openConversationFilters,
              icon: Badge(
                isLabelVisible: filterCount > 0,
                label: Text('$filterCount'),
                child: Icon(
                  Icons.tune_rounded,
                  color: filterCount > 0 ? AppColors.accent(context) : null,
                ),
              ),
            ),
          if (canManage)
            IconButton(
              icon: const Icon(Icons.payments_outlined),
              tooltip: 'Record ad spend',
              onPressed: _openRecordSpend,
            ),
          IconButton(
            icon: const Icon(Icons.date_range_rounded),
            tooltip: 'Select date range',
            onPressed: () => _pickDateRange(state.days),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Analytics'),
            Tab(text: 'Conversations'),
            Tab(text: 'Campaigns'),
          ],
        ),
      ),
      floatingActionButton: PermissionGate(
        permission: 'ads.manage',
        child: FloatingActionButton.extended(
          onPressed: _openCreateCampaign,
          icon: const Icon(Icons.add_rounded),
          label: const Text('New campaign'),
        ),
      ),
      body: state.isLoading && state.analytics == null
          ? const AppLoader()
          : (state.errorMessage != null && state.analytics == null)
              ? AppErrorState(
                  message: state.errorMessage!,
                  onRetry: controller.loadAll,
                )
              : TabBarView(
                  controller: _tabController,
                  children: [
                    CrmAdsAnalyticsTab(
                      state: state,
                      onRefresh: controller.loadAll,
                    ),
                    CrmAdsConversationsTab(
                      state: state,
                      searchController: _searchController,
                      onSearchChanged: (v) =>
                          _debouncer.run(() => controller.setSearchQuery(v)),
                      onResetFilters: () {
                        _searchController.clear();
                        controller.resetConversationFilters();
                      },
                      onRefresh: controller.loadConversations,
                    ),
                    CrmAdsCampaignsTab(
                      campaigns: state.campaigns,
                      canManage: canManage,
                      onCreateCampaign: _openCreateCampaign,
                      onDeleteCampaign: _confirmDeleteCampaign,
                      onRefresh: controller.loadAll,
                    ),
                  ],
                ),
    );
  }
}
