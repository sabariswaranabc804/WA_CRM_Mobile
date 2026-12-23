import 'package:wa_crm_mobile/core/utils/json_utils.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/domain/models/crm_dashboard_model.dart';

/// Complete CRM Report payload from `GET /api/v1/crm/reports`.
class CrmReportData {
  final String? pipelineName;
  final CrmKpiMetric newDealsMetric;
  final CrmKpiMetric wonDealsMetric;
  final CrmKpiMetric lostDealsMetric;
  final CrmKpiMetric wonRevenueMetric;
  final CrmKpiMetric conversionRateMetric;
  final List<CrmFunnelStage> funnel;
  final List<CrmStageTimeStat> stageTimes;
  final List<CrmSourceStat> sources;
  final List<CrmSourceStat> channels;
  final List<CrmOwnerStat> owners;
  final List<Map<String, dynamic>> lostReasons;
  final int tasksCreated;
  final int tasksCompleted;
  final int tasksDueToday;
  final int tasksOverdue;
  final List<CrmActivityTypeStat> activityByType;

  const CrmReportData({
    this.pipelineName,
    this.newDealsMetric = const CrmKpiMetric(),
    this.wonDealsMetric = const CrmKpiMetric(),
    this.lostDealsMetric = const CrmKpiMetric(),
    this.wonRevenueMetric = const CrmKpiMetric(),
    this.conversionRateMetric = const CrmKpiMetric(),
    this.funnel = const [],
    this.stageTimes = const [],
    this.sources = const [],
    this.channels = const [],
    this.owners = const [],
    this.lostReasons = const [],
    this.tasksCreated = 0,
    this.tasksCompleted = 0,
    this.tasksDueToday = 0,
    this.tasksOverdue = 0,
    this.activityByType = const [],
  });

  int get newDeals => newDealsMetric.intValue;
  int get wonDeals => wonDealsMetric.intValue;
  int get lostDeals => lostDealsMetric.intValue;
  int get wonRevenuePaise => wonRevenueMetric.intValue;
  double get winRate => conversionRateMetric.value;
  int get totalLoggedActivities =>
      activityByType.fold<int>(0, (sum, a) => sum + a.count);

  factory CrmReportData.fromJson(Map<String, dynamic> json) {
    final kpis = _asMap(json['kpis']);
    final pipeline = _asMap(json['pipeline']);
    final activities = _asMap(json['activities']);
    final tasks = _asMap(activities['tasks']);

    return CrmReportData(
      pipelineName: pipeline['name']?.toString(),
      newDealsMetric: CrmKpiMetric.fromDynamic(kpis['new_deals']),
      wonDealsMetric: CrmKpiMetric.fromDynamic(kpis['won_deals']),
      lostDealsMetric: CrmKpiMetric.fromDynamic(kpis['lost_deals']),
      wonRevenueMetric: CrmKpiMetric.fromDynamic(kpis['won_revenue_paise']),
      conversionRateMetric: CrmKpiMetric.fromDynamic(kpis['conversion_rate']),
      funnel: _asMapList(json['funnel']).map(CrmFunnelStage.fromJson).toList(),
      stageTimes: _asMapList(json['stage_times'])
          .map(CrmStageTimeStat.fromJson)
          .toList(),
      sources: _asMapList(json['sources']).map(CrmSourceStat.fromJson).toList(),
      channels:
          _asMapList(json['channels']).map(CrmSourceStat.fromJson).toList(),
      owners: _asMapList(json['owners']).map(CrmOwnerStat.fromJson).toList(),
      lostReasons: _asMapList(json['lost_reasons']),
      tasksCreated: asInt(tasks['created']),
      tasksCompleted: asInt(tasks['completed']),
      tasksDueToday: asInt(tasks['due_today']),
      tasksOverdue: asInt(tasks['overdue']),
      activityByType: _asMapList(activities['by_type'])
          .map(CrmActivityTypeStat.fromJson)
          .toList(),
    );
  }
}

class CrmStageTimeStat {
  final String name;
  final int moves;
  final double avgHours;
  final int? slaHours;

  const CrmStageTimeStat({
    required this.name,
    this.moves = 0,
    this.avgHours = 0,
    this.slaHours,
  });

  String get slaLabel {
    if (slaHours == null || slaHours! <= 0) return 'No SLA';
    if (slaHours! >= 24 && slaHours! % 24 == 0) return 'SLA ${slaHours! ~/ 24}d';
    return 'SLA ${slaHours}h';
  }

  factory CrmStageTimeStat.fromJson(Map<String, dynamic> json) {
    final rawAvg = json['avg_hours'];
    return CrmStageTimeStat(
      name: json['name']?.toString() ?? '',
      moves: asInt(json['moves']),
      avgHours: rawAvg is num
          ? rawAvg.toDouble()
          : double.tryParse(rawAvg?.toString() ?? '') ?? 0,
      slaHours: json['sla_hours'] == null ? null : asInt(json['sla_hours']),
    );
  }
}

class CrmActivityTypeStat {
  final String type;
  final int count;

  const CrmActivityTypeStat({required this.type, this.count = 0});

  String get displayLabel {
    final cleaned = type.replaceAll('_', ' ').trim();
    if (cleaned.isEmpty) return 'Other';
    return cleaned[0].toUpperCase() + cleaned.substring(1);
  }

  factory CrmActivityTypeStat.fromJson(Map<String, dynamic> json) =>
      CrmActivityTypeStat(
        type: json['type']?.toString() ?? 'other',
        count: asInt(json['count']),
      );
}

Map<String, dynamic> _asMap(dynamic value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) return Map<String, dynamic>.from(value);
  return const <String, dynamic>{};
}

List<Map<String, dynamic>> _asMapList(dynamic value) {
  if (value is! List) return const [];
  return value.whereType<Map>().map(Map<String, dynamic>.from).toList();
}
