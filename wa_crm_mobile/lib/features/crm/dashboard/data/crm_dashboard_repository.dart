import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/domain/models/crm_dashboard_model.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';

part 'crm_dashboard_repository.g.dart';

@riverpod
CrmDashboardRepository crmDashboardRepository(Ref ref) {
  return CrmDashboardRepository(apiClient: ref.watch(apiClientProvider));
}

class CrmDashboardRepository {
  final ApiClient apiClient;

  CrmDashboardRepository({required this.apiClient});

  Future<CrmDashboardData> getDashboard({
    required CrmPeriod period,
    String? pipelineId,
    String? ownerId,
  }) async {
    final range = period.dateRange();
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmDashboard,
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
    return CrmDashboardData.fromJson(data);
  }
}
