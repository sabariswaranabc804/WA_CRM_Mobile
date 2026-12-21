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

class CrmReportData {
  final int newDeals;
  final int wonDeals;
  final int lostDeals;
  final int wonRevenuePaise;
  final List<Map<String, dynamic>> sources;
  final List<Map<String, dynamic>> channels;
  final List<Map<String, dynamic>> owners;

  const CrmReportData({
    this.newDeals = 0,
    this.wonDeals = 0,
    this.lostDeals = 0,
    this.wonRevenuePaise = 0,
    this.sources = const [],
    this.channels = const [],
    this.owners = const [],
  });

  factory CrmReportData.fromJson(Map<String, dynamic> json) {
    final kpis = json['kpis'] is Map
        ? Map<String, dynamic>.from(json['kpis'] as Map)
        : <String, dynamic>{};
    List<Map<String, dynamic>> listOf(String key) {
      final raw = json[key];
      if (raw is! List) return const [];
      return raw.whereType<Map>().map(Map<String, dynamic>.from).toList();
    }

    return CrmReportData(
      newDeals: asInt(kpis['new_deals']),
      wonDeals: asInt(kpis['won_deals']),
      lostDeals: asInt(kpis['lost_deals']),
      wonRevenuePaise: asInt(kpis['won_revenue_paise']),
      sources: listOf('sources'),
      channels: listOf('channels'),
      owners: listOf('owners'),
    );
  }
}

final crmReportsRepositoryProvider = Provider<CrmReportsRepository>((ref) {
  return CrmReportsRepository(apiClient: ref.watch(apiClientProvider));
});

class CrmReportsRepository {
  final ApiClient apiClient;
  CrmReportsRepository({required this.apiClient});

  Future<CrmReportData> getReports(CrmPeriod period) async {
    final range = period.dateRange();
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmReports,
      queryParameters: {
        'from': CrmFormatters.toIsoDate(range.from),
        'to': CrmFormatters.toIsoDate(range.to),
      },
    );
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    final data = raw['data'] is Map
        ? Map<String, dynamic>.from(raw['data'] as Map)
        : raw;
    return CrmReportData.fromJson(data);
  }
}

class CrmReportsState {
  final CrmPeriod period;
  final CrmReportData? data;
  final bool isLoading;
  final String? errorMessage;

  const CrmReportsState({
    this.period = CrmPeriod.thisMonth,
    this.data,
    this.isLoading = true,
    this.errorMessage,
  });

  CrmReportsState copyWith({
    CrmPeriod? period,
    CrmReportData? data,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CrmReportsState(
      period: period ?? this.period,
      data: data ?? this.data,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class CrmReportsController extends Notifier<CrmReportsState> {
  @override
  CrmReportsState build() {
    Future.microtask(() => load());
    return const CrmReportsState(isLoading: true);
  }

  Future<void> setPeriod(CrmPeriod period) async {
    if (state.period == period) return;
    state = state.copyWith(period: period);
    await load();
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final data =
          await ref.read(crmReportsRepositoryProvider).getReports(state.period);
      if (!ref.mounted) return;
      state = state.copyWith(data: data, isLoading: false, clearError: true);
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }
}

final crmReportsControllerProvider =
    NotifierProvider.autoDispose<CrmReportsController, CrmReportsState>(
  CrmReportsController.new,
);

class CrmReportsScreen extends ConsumerWidget {
  const CrmReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(crmReportsControllerProvider);
    final controller = ref.read(crmReportsControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('CRM Reports'),
        actions: [
          IconButton(
            icon: const Icon(Icons.date_range_rounded),
            tooltip: 'Select period',
            onPressed: () async {
              final picked = await showAppSelectSheet<CrmPeriod>(
                context,
                title: 'Select period',
                selectedValue: state.period,
                options: CrmPeriod.values
                    .map((p) => AppSelectOption(value: p, label: p.label))
                    .toList(),
              );
              if (picked != null) controller.setPeriod(picked);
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
    CrmReportsState state,
    CrmReportsController controller,
  ) {
    if (state.isLoading && state.data == null) return const AppLoader();
    if (state.errorMessage != null && state.data == null) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: controller.load,
      );
    }
    final r = state.data;
    if (r == null) {
      return const AppEmptyState(
        icon: Icons.bar_chart_rounded,
        title: 'No report data',
      );
    }

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        AppBadge(label: state.period.label),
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
              label: 'New Deals',
              value: '${r.newDeals}',
              icon: Icons.fiber_new_rounded,
            ),
            CrmKpiCard(
              label: 'Won Deals',
              value: '${r.wonDeals}',
              icon: Icons.emoji_events_outlined,
              color: AppColors.success,
            ),
            CrmKpiCard(
              label: 'Lost Deals',
              value: '${r.lostDeals}',
              icon: Icons.cancel_outlined,
              color: AppColors.danger,
            ),
            CrmKpiCard(
              label: 'Won Revenue',
              value: CrmFormatters.formatPaise(r.wonRevenuePaise),
              icon: Icons.currency_rupee_rounded,
              color: AppColors.success700,
            ),
          ],
        ),
        if (r.sources.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'By Source',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.sm),
                ...r.sources.map(
                  (s) => AppInfoRow(
                    s['label']?.toString() ?? 'Source',
                    '${asInt(s['deals'])} deals • ${asInt(s['won_count'])} won',
                  ),
                ),
              ],
            ),
          ),
        ],
        if (r.owners.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Owner Performance',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.sm),
                ...r.owners.map(
                  (o) => AppInfoRow(
                    o['owner_name']?.toString() ?? 'Unassigned',
                    '${asInt(o['deals'])} deals • ${CrmFormatters.formatPaise(asInt(o['won_value_paise']))}',
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
