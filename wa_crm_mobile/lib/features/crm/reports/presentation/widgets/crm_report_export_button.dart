import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/reports/domain/models/crm_report_model.dart';
import 'package:wa_crm_mobile/features/crm/reports/presentation/controllers/crm_reports_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Compact permission-gated `CSV` export button for CRM Report sections.
class CrmReportExportButton extends ConsumerWidget {
  final CrmReportExportSection section;

  const CrmReportExportButton({
    super.key,
    required this.section,
  });

  Future<void> _handleTap(BuildContext context, WidgetRef ref) async {
    try {
      await ref
          .read(crmReportsControllerProvider.notifier)
          .exportSection(section);
    } catch (e) {
      if (!context.mounted) return;
      showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!can(ref, 'crm.report.export')) return const SizedBox.shrink();

    final state = ref.watch(crmReportsControllerProvider);
    final isExporting = state.exportingSection == section.key;
    final isBusy = state.exportingSection != null;

    return Tooltip(
      message: 'Export ${section.label} as CSV',
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        onTap: isBusy ? null : () => _handleTap(context, ref),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            border: Border.all(color: AppColors.border(context)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isExporting)
                const SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(strokeWidth: 1.8),
                )
              else
                Icon(
                  Icons.download_rounded,
                  size: 13,
                  color: AppColors.accent(context),
                ),
              const SizedBox(width: 4),
              Text(
                'CSV',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: isBusy && !isExporting
                      ? AppColors.subtitle(context)
                      : AppColors.accent(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
