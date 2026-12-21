import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/controllers/crm_deal_detail_controller.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmDealDetailScreen extends ConsumerWidget {
  final String dealId;

  const CrmDealDetailScreen({super.key, required this.dealId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(crmDealDetailControllerProvider(dealId));
    final controller = ref.read(crmDealDetailControllerProvider(dealId).notifier);

    return Scaffold(
      appBar: AppBar(title: Text(state.deal?.displayTitle ?? 'Deal Details')),
      body: RefreshIndicator(
        onRefresh: controller.load,
        child: _buildBody(context, state, controller),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    CrmDealDetailState state,
    CrmDealDetailController controller,
  ) {
    if (state.isLoading && state.deal == null) {
      return const AppLoader();
    }
    if (state.errorMessage != null && state.deal == null) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: controller.load,
      );
    }
    final deal = state.deal;
    if (deal == null) {
      return const AppEmptyState(
        icon: Icons.work_off_outlined,
        title: 'Deal not found',
      );
    }

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      deal.displayTitle,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  AppBadge.status(deal.status),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              AppInfoRow('Value', CrmFormatters.formatPaise(deal.valuePaise)),
              if (deal.stageName != null && deal.stageName!.isNotEmpty)
                AppInfoRow('Stage', deal.stageName!),
              if (deal.priority != null && deal.priority!.isNotEmpty)
                AppInfoRow('Priority', deal.priority!.toUpperCase()),
              if (deal.source != null && deal.source!.isNotEmpty)
                AppInfoRow('Source', deal.source!),
              if (deal.ownerName != null && deal.ownerName!.isNotEmpty)
                AppInfoRow('Owner', deal.ownerName!),
              if (deal.expectedCloseDate != null &&
                  deal.expectedCloseDate!.isNotEmpty)
                AppInfoRow('Expected close', deal.expectedCloseDate!),
            ],
          ),
        ),
        if (deal.contactName != null || deal.contactPhone != null) ...[
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Contact',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.sm),
                if (deal.contactName != null && deal.contactName!.isNotEmpty)
                  AppInfoRow('Name', deal.contactName!),
                if (deal.contactPhone != null && deal.contactPhone!.isNotEmpty)
                  AppInfoRow('Phone', deal.contactPhone!),
                if (deal.contactEmail != null && deal.contactEmail!.isNotEmpty)
                  AppInfoRow('Email', deal.contactEmail!),
                if (deal.contactPhone != null &&
                    deal.contactPhone!.trim().isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.call_outlined, size: 18),
                          label: const Text('Call'),
                          onPressed: () => launchUrl(
                            Uri.parse('tel:${deal.contactPhone!.trim()}'),
                            mode: LaunchMode.externalApplication,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.accent(context),
                          ),
                          icon: const Icon(Icons.chat_outlined, size: 18),
                          label: const Text('WhatsApp'),
                          onPressed: () {
                            final digits = deal.contactPhone!
                                .replaceAll(RegExp(r'[^\d]'), '');
                            launchUrl(
                              Uri.parse('https://wa.me/$digits'),
                              mode: LaunchMode.externalApplication,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
        if (deal.attributes.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Additional Details',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.sm),
                ...deal.attributes.entries
                    .where((e) => e.value != null && '${e.value}'.isNotEmpty)
                    .map((e) => AppInfoRow(e.key, '${e.value}')),
              ],
            ),
          ),
        ],
        if (state.tasks.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tasks (${state.tasks.length})',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                ...state.tasks.map(
                  (t) => AppInfoRow(t.title, t.status.toUpperCase()),
                ),
              ],
            ),
          ),
        ],
        if (state.activities.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Timeline (${state.activities.length})',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                ...state.activities.map(
                  (a) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          [
                            a.type.toUpperCase(),
                            if (a.userName != null) a.userName!,
                          ].join(' • '),
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.accent(context),
                          ),
                        ),
                        if (a.body != null && a.body!.isNotEmpty)
                          Text(
                            a.body!,
                            style: const TextStyle(fontSize: 13),
                          ),
                      ],
                    ),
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
