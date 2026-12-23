import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/utils/debouncer.dart';
import 'package:wa_crm_mobile/features/crm/ads/presentation/controllers/crm_ads_controller.dart';
import 'package:wa_crm_mobile/features/crm/ads/presentation/widgets/crm_ad_campaign_form_sheet.dart';
import 'package:wa_crm_mobile/features/crm/ads/presentation/widgets/crm_ads_tabs.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

export 'package:wa_crm_mobile/features/crm/ads/domain/models/crm_ads_model.dart';

class CrmAdsScreen extends ConsumerStatefulWidget {
  const CrmAdsScreen({super.key});

  @override
  ConsumerState<CrmAdsScreen> createState() => _CrmAdsScreenState();
}

class _CrmAdsScreenState extends ConsumerState<CrmAdsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Debouncer _debouncer = Debouncer(kSearchDebounce);

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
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

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Ads'),
          actions: [
            IconButton(
              icon: const Icon(Icons.date_range_rounded),
              tooltip: 'Select date range',
              onPressed: () => _pickDateRange(state.days),
            ),
          ],
          bottom: const TabBar(
            tabs: [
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
                        onLeadStatusChanged: controller.setLeadStatusFilter,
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
                        onRefresh: controller.loadAll,
                      ),
                    ],
                  ),
      ),
    );
  }
}
