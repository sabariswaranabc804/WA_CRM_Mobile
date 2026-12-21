import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/deals/data/crm_deals_repository.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmPipelinesState {
  final List<CrmPipeline> pipelines;
  final bool isLoading;
  final String? errorMessage;

  const CrmPipelinesState({
    this.pipelines = const [],
    this.isLoading = true,
    this.errorMessage,
  });

  CrmPipelinesState copyWith({
    List<CrmPipeline>? pipelines,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CrmPipelinesState(
      pipelines: pipelines ?? this.pipelines,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class CrmPipelinesController extends Notifier<CrmPipelinesState> {
  @override
  CrmPipelinesState build() {
    Future.microtask(() => load());
    return const CrmPipelinesState(isLoading: true);
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final list = await ref.read(crmDealsRepositoryProvider).getPipelines();
      if (!ref.mounted) return;
      state = state.copyWith(
        pipelines: list,
        isLoading: false,
        clearError: true,
      );
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }
}

final crmPipelinesControllerProvider =
    NotifierProvider.autoDispose<CrmPipelinesController, CrmPipelinesState>(
  CrmPipelinesController.new,
);

class CrmPipelinesScreen extends ConsumerWidget {
  const CrmPipelinesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(crmPipelinesControllerProvider);
    final controller = ref.read(crmPipelinesControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Pipelines')),
      body: RefreshIndicator(
        onRefresh: controller.load,
        child: state.isLoading && state.pipelines.isEmpty
            ? const AppLoader()
            : state.errorMessage != null && state.pipelines.isEmpty
                ? AppErrorState(
                    message: state.errorMessage!,
                    onRetry: controller.load,
                  )
                : state.pipelines.isEmpty
                    ? const AppEmptyState(
                        icon: Icons.alt_route_rounded,
                        title: 'No pipelines configured',
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        itemCount: state.pipelines.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.md),
                        itemBuilder: (ctx, i) {
                          final p = state.pipelines[i];
                          return AppCard(
                            margin: EdgeInsets.zero,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        p.name,
                                        style: const TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    if (p.isDefault)
                                      const AppBadge(label: 'Default'),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${p.leadCount} deals • ${p.stages.length} stages',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: AppColors.subtitle(ctx),
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                ...p.stages.map(
                                  (s) => AppInfoRow(
                                    s.name,
                                    '${s.stageType.toUpperCase()} • ${s.probability}%${s.slaHours != null ? ' • ${s.slaHours}h SLA' : ''}',
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
      ),
    );
  }
}
