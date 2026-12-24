import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
// import 'package:share_plus/share_plus.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/deals/data/crm_deals_repository.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/data/crm_leads_repository.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/reports/data/crm_reports_repository.dart';
import 'package:wa_crm_mobile/features/crm/reports/domain/models/crm_report_model.dart';
import 'package:wa_crm_mobile/features/crm/reports/presentation/controllers/state/crm_reports_controller_state.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';

export 'package:wa_crm_mobile/features/crm/reports/presentation/controllers/state/crm_reports_controller_state.dart';

part 'crm_reports_controller.g.dart';

@riverpod
class CrmReportsController extends _$CrmReportsController {
  @override
  CrmReportsControllerState build() {
    Future.microtask(() {
      load();
      loadLookups();
    });
    return CrmReportsControllerState.initial();
  }

  Future<void> loadLookups() async {
    try {
      final results = await Future.wait([
        ref.read(crmDealsRepositoryProvider).getPipelines(),
        ref.read(crmLeadsRepositoryProvider).getOwners(),
      ]);
      if (!ref.mounted) return;
      state = state.copyWith(
        pipelines: results[0] as List<CrmPipeline>,
        owners: results[1] as List<CrmLeadOwnerOption>,
      );
    } catch (_) {}
  }

  Future<void> applyFilters({
    required CrmPeriod period,
    required String? pipelineId,
    required String? ownerId,
  }) async {
    state = state.copyWith(
      period: period,
      pipelineId:
          (pipelineId == null || pipelineId.isEmpty) ? null : pipelineId,
      ownerId: (ownerId == null || ownerId.isEmpty) ? null : ownerId,
    );
    await load();
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final data = await ref.read(crmReportsRepositoryProvider).getReports(
            period: state.period,
            pipelineId: state.pipelineId,
            ownerId: state.ownerId,
          );
      if (!ref.mounted) return;
      state = state.copyWith(data: data, isLoading: false, errorMessage: null);
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }

  Future<void> exportSection(CrmReportExportSection section) async {
    if (state.exportingSection != null) return;
    state = state.copyWith(exportingSection: section.key);
    try {
      final csv = await ref.read(crmReportsRepositoryProvider).exportCsv(
            period: state.period,
            section: section,
            pipelineId: state.pipelineId,
            ownerId: state.ownerId,
          );
      final dir = await getTemporaryDirectory();
      final range = state.period.dateRange();
      final fileName =
          'crm_report_${section.key}_${CrmFormatters.toIsoDate(range.from)}_${CrmFormatters.toIsoDate(range.to)}.csv';
      final file = File('${dir.path}/$fileName');
      await file.writeAsString(csv);
       await FilePicker.saveFile(
  dialogTitle: 'Download CRM Report',
  fileName: fileName,
  type: FileType.custom,
  allowedExtensions: ['csv'],
  bytes: Uint8List.fromList(utf8.encode(csv)),
);
      // await SharePlus.instance.share(
      //   ShareParams(
      //     files: [XFile(file.path, mimeType: 'text/csv')],
      //     subject: 'CRM Report — ${section.label}',
      //   ),
      // );
    } finally {
      if (ref.mounted) {
        state = state.copyWith(exportingSection: null);
      }
    }
  }
}
