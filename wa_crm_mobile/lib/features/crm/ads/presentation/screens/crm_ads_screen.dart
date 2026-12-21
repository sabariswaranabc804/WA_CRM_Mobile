import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_kpi_card.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmAdsAnalytics {
  final int spendPaise;
  final int leads;
  final int wonLeads;
  final int cplPaise;
  final double roas;
  final List<Map<String, dynamic>> campaigns;

  const CrmAdsAnalytics({
    this.spendPaise = 0,
    this.leads = 0,
    this.wonLeads = 0,
    this.cplPaise = 0,
    this.roas = 0,
    this.campaigns = const [],
  });

  factory CrmAdsAnalytics.fromJson(Map<String, dynamic> json) {
    final totals = json['totals'] is Map
        ? Map<String, dynamic>.from(json['totals'] as Map)
        : <String, dynamic>{};
    final rawCampaigns = json['campaigns'];
    final campaigns = rawCampaigns is List
        ? rawCampaigns
            .whereType<Map>()
            .map(Map<String, dynamic>.from)
            .toList()
        : const <Map<String, dynamic>>[];
    final rawRoas = totals['roas'];
    return CrmAdsAnalytics(
      spendPaise: asInt(totals['spend_paise']),
      leads: asInt(totals['leads']),
      wonLeads: asInt(totals['won_leads']),
      cplPaise: asInt(totals['cpl_paise']),
      roas: rawRoas is num
          ? rawRoas.toDouble()
          : double.tryParse(rawRoas?.toString() ?? '') ?? 0,
      campaigns: campaigns,
    );
  }
}

final crmAdsRepositoryProvider = Provider<CrmAdsRepository>((ref) {
  return CrmAdsRepository(apiClient: ref.watch(apiClientProvider));
});

class CrmAdsRepository {
  final ApiClient apiClient;
  CrmAdsRepository({required this.apiClient});

  Future<CrmAdsAnalytics> getAnalytics({int days = 30}) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.adsAnalytics,
      queryParameters: {'days': days},
    );
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    final data = raw['data'] is Map
        ? Map<String, dynamic>.from(raw['data'] as Map)
        : raw;
    return CrmAdsAnalytics.fromJson(data);
  }
}

class CrmAdsState {
  final int days;
  final CrmAdsAnalytics? analytics;
  final bool isLoading;
  final String? errorMessage;

  const CrmAdsState({
    this.days = 30,
    this.analytics,
    this.isLoading = true,
    this.errorMessage,
  });

  CrmAdsState copyWith({
    int? days,
    CrmAdsAnalytics? analytics,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CrmAdsState(
      days: days ?? this.days,
      analytics: analytics ?? this.analytics,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class CrmAdsController extends Notifier<CrmAdsState> {
  @override
  CrmAdsState build() {
    Future.microtask(() => load());
    return const CrmAdsState(isLoading: true);
  }

  Future<void> setDays(int days) async {
    if (state.days == days) return;
    state = state.copyWith(days: days);
    await load();
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final data =
          await ref.read(crmAdsRepositoryProvider).getAnalytics(days: state.days);
      if (!ref.mounted) return;
      state = state.copyWith(analytics: data, isLoading: false, clearError: true);
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }
}

final crmAdsControllerProvider =
    NotifierProvider.autoDispose<CrmAdsController, CrmAdsState>(
  CrmAdsController.new,
);

class CrmAdsScreen extends ConsumerWidget {
  const CrmAdsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(crmAdsControllerProvider);
    final controller = ref.read(crmAdsControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ads'),
        actions: [
          IconButton(
            icon: const Icon(Icons.date_range_rounded),
            tooltip: 'Select date range',
            onPressed: () async {
              final picked = await showAppSelectSheet<int>(
                context,
                title: 'Select date range',
                selectedValue: state.days,
                options: const [
                  AppSelectOption(value: 7, label: 'Last 7 days'),
                  AppSelectOption(value: 30, label: 'Last 30 days'),
                  AppSelectOption(value: 90, label: 'Last 90 days'),
                  AppSelectOption(value: 365, label: 'Last 12 months'),
                ],
              );
              if (picked != null) controller.setDays(picked);
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.load,
        child: _buildBody(context, state, controller),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    CrmAdsState state,
    CrmAdsController controller,
  ) {
    if (state.isLoading && state.analytics == null) return const AppLoader();
    if (state.errorMessage != null && state.analytics == null) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: controller.load,
      );
    }
    final a = state.analytics;
    if (a == null) {
      return const AppEmptyState(
        icon: Icons.campaign_outlined,
        title: 'No ads analytics',
      );
    }

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        AppBadge(label: 'Last ${state.days} days'),
        const SizedBox(height: AppSpacing.md),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: AppSpacing.md,
          mainAxisSpacing: AppSpacing.md,
          childAspectRatio: 1.4,
          children: [
            CrmKpiCard(
              label: 'Ad Spend',
              value: CrmFormatters.formatPaise(a.spendPaise),
              icon: Icons.payments_outlined,
            ),
            CrmKpiCard(
              label: 'Leads',
              value: '${a.leads}',
              subtitle: '${a.wonLeads} won',
              icon: Icons.person_add_alt_outlined,
              color: AppColors.info,
            ),
            CrmKpiCard(
              label: 'Cost / Lead',
              value: CrmFormatters.formatPaise(a.cplPaise),
              icon: Icons.trending_down_rounded,
              color: AppColors.warning,
            ),
            CrmKpiCard(
              label: 'ROAS',
              value: '${a.roas.toStringAsFixed(2)}x',
              icon: Icons.trending_up_rounded,
              color: AppColors.success,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        if (a.campaigns.isEmpty)
          const AppEmptyState(
            icon: Icons.campaign_outlined,
            title: 'No ad campaigns yet',
          )
        else
          ...a.campaigns.map(
            (c) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: AppCard(
                margin: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      c['name']?.toString() ?? 'Campaign',
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    AppInfoRow(
                      'Spend',
                      CrmFormatters.formatPaise(asInt(c['spend_paise'])),
                    ),
                    AppInfoRow('Leads', '${asInt(c['leads'])}'),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
