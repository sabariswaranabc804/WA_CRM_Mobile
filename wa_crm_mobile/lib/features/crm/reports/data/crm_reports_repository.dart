import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/crm/reports/domain/models/crm_report_model.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';

part 'crm_reports_repository.g.dart';

@riverpod
CrmReportsRepository crmReportsRepository(Ref ref) {
  return CrmReportsRepository(apiClient: ref.watch(apiClientProvider));
}

class CrmReportsRepository {
  final ApiClient apiClient;

  CrmReportsRepository({required this.apiClient});

  Future<CrmReportData> getReports({
    required CrmPeriod period,
    String? pipelineId,
    String? ownerId,
  }) async {
    final range = period.dateRange();
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmReports,
      queryParameters: {
        'from': CrmFormatters.toIsoDate(range.from),
        'to': CrmFormatters.toIsoDate(range.to),
        if (pipelineId != null && pipelineId.isNotEmpty)
          'pipeline_id': pipelineId,
        if (ownerId != null && ownerId.isNotEmpty) 'owner_id': ownerId,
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

  Future<String> exportCsv({
    required CrmPeriod period,
    required CrmReportExportSection section,
    String? pipelineId,
    String? ownerId,
  }) {
    final range = period.dateRange();
    return apiClient.getRawTextApiConnection(
      url: ApiEndpoints.crmReportsExport,
      queryParameters: {
        'from': CrmFormatters.toIsoDate(range.from),
        'to': CrmFormatters.toIsoDate(range.to),
        'report': section.key,
        if (pipelineId != null && pipelineId.isNotEmpty)
          'pipeline_id': pipelineId,
        if (ownerId != null && ownerId.isNotEmpty) 'owner_id': ownerId,
      },
    );
  }
}
