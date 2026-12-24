import 'package:intl/intl.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/domain/models/crm_dashboard_model.dart';

/// Supported CSV export sections for `GET /api/v1/crm/reports/export`.
enum CrmReportExportSection {
  trend('trend', 'Trend'),
  funnel('funnel', 'Funnel'),
  stages('stages', 'Stages'),
  owners('owners', 'Owners'),
  sources('sources', 'Sources'),
  channels('channels', 'Channels'),
  lostReasons('lost_reasons', 'Lost reasons');

  final String key;
  final String label;

  const CrmReportExportSection(this.key, this.label);
}

/// Complete CRM Report payload from `GET /api/v1/crm/reports`.
class CrmReportData {
  final String? periodFrom;
  final String? periodTo;
  final String? previousPeriodFrom;
  final String? previousPeriodTo;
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
  final CrmReportTrend trend;

  const CrmReportData({
    this.periodFrom,
    this.periodTo,
    this.previousPeriodFrom,
    this.previousPeriodTo,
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
    this.trend = const CrmReportTrend(),
  });

  int get newDeals => newDealsMetric.intValue;
  int get wonDeals => wonDealsMetric.intValue;
  int get lostDeals => lostDealsMetric.intValue;
  int get wonRevenuePaise => wonRevenueMetric.intValue;
  double get winRate => conversionRateMetric.value;
  int get totalLoggedActivities =>
      activityByType.fold<int>(0, (sum, a) => sum + a.count);

  /// e.g. `1 Dec – 24 Dec vs 7 Nov – 30 Nov`
  String? get comparisonRangeLabel {
    final cur = _formatRange(periodFrom, periodTo);
    final prev = _formatRange(previousPeriodFrom, previousPeriodTo);
    if (cur == null) return null;
    if (prev == null) return cur;
    return '$cur vs $prev';
  }

  /// e.g. `Contacted 100% → Eligibility / KYC 0%`
  String? get funnelStepConversionText {
    if (funnel.length < 2) return null;
    final steps = funnel.skip(1).map((s) {
      final pct = s.stepConversion.toStringAsFixed(0);
      return '${s.name} $pct%';
    }).join(' → ');
    return 'Step conversion: $steps';
  }

  factory CrmReportData.fromJson(Map<String, dynamic> json) {
    final period = _asMap(json['period']);
    final prevPeriod = _asMap(json['previous_period']);
    final kpis = _asMap(json['kpis']);
    final pipeline = _asMap(json['pipeline']);
    final activities = _asMap(json['activities']);
    final tasks = _asMap(activities['tasks']);
    final trendMap = _asMap(json['trend']);

    return CrmReportData(
      periodFrom: period['from']?.toString(),
      periodTo: period['to']?.toString(),
      previousPeriodFrom: prevPeriod['from']?.toString(),
      previousPeriodTo: prevPeriod['to']?.toString(),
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
      trend: CrmReportTrend.fromJson(trendMap),
    );
  }
}

class CrmReportTrend {
  final String granularity;
  final List<CrmTrendBucket> buckets;

  const CrmReportTrend({
    this.granularity = 'day',
    this.buckets = const [],
  });

  bool get hasActivity =>
      buckets.any((b) => b.created > 0 || b.won > 0);

  factory CrmReportTrend.fromJson(Map<String, dynamic> json) {
    return CrmReportTrend(
      granularity: json['granularity']?.toString() ?? 'day',
      buckets: _asMapList(json['buckets'])
          .map(CrmTrendBucket.fromJson)
          .toList(),
    );
  }
}

class CrmTrendBucket {
  final String bucket;
  final int created;
  final int won;
  final int wonValuePaise;

  const CrmTrendBucket({
    required this.bucket,
    this.created = 0,
    this.won = 0,
    this.wonValuePaise = 0,
  });

  String get shortLabel {
    final dt = DateTime.tryParse(bucket);
    if (dt == null) return bucket;
    return DateFormat('d MMM').format(dt);
  }

  factory CrmTrendBucket.fromJson(Map<String, dynamic> json) => CrmTrendBucket(
        bucket: json['bucket']?.toString() ?? '',
        created: asInt(json['created']),
        won: asInt(json['won']),
        wonValuePaise: asInt(json['won_value_paise']),
      );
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

  String get detailSummary {
    final avgText = avgHours > 0 ? '${avgHours.toStringAsFixed(1)}h' : '—';
    final slaPart = (slaHours != null && slaHours! > 0) ? ' / $slaLabel' : '';
    return '$avgText$slaPart · $moves moves';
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
    return cleaned
        .split(' ')
        .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }

  factory CrmActivityTypeStat.fromJson(Map<String, dynamic> json) =>
      CrmActivityTypeStat(
        type: json['type']?.toString() ?? 'other',
        count: asInt(json['count']),
      );
}

String? _formatRange(String? fromRaw, String? toRaw) {
  if (fromRaw == null || toRaw == null) return null;
  final from = DateTime.tryParse(fromRaw);
  final to = DateTime.tryParse(toRaw);
  if (from == null || to == null) return null;
  final fmt = DateFormat('d MMM');
  return '${fmt.format(from)} – ${fmt.format(to)}';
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
