import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/data/crm_dashboard_repository.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/domain/models/crm_dashboard_model.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';

class CrmDashboardState {
  final CrmPeriod period;
  final CrmDashboardData? data;
  final bool isLoading;
  final String? errorMessage;

  const CrmDashboardState({
    this.period = CrmPeriod.thisMonth,
    this.data,
    this.isLoading = true,
    this.errorMessage,
  });

  CrmDashboardState copyWith({
    CrmPeriod? period,
    CrmDashboardData? data,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CrmDashboardState(
      period: period ?? this.period,
      data: data ?? this.data,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class CrmDashboardController extends Notifier<CrmDashboardState> {
  @override
  CrmDashboardState build() {
    Future.microtask(() => load());
    return const CrmDashboardState(isLoading: true);
  }

  Future<void> setPeriod(CrmPeriod period) async {
    if (state.period == period) return;
    state = state.copyWith(period: period);
    await load();
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final repo = ref.read(crmDashboardRepositoryProvider);
      final data = await repo.getDashboard(period: state.period);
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

final crmDashboardControllerProvider =
    NotifierProvider.autoDispose<CrmDashboardController, CrmDashboardState>(
  CrmDashboardController.new,
);
