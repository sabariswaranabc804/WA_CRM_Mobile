import 'package:wa_crm_mobile/core/utils/json_utils.dart';

class CrmDashboardData {
  final CrmDashboardKpis kpis;
  final String? pipelineId;
  final String? pipelineName;
  final String? periodFrom;
  final String? periodTo;
  final List<CrmFunnelStage> funnel;
  final List<CrmPipelineSnapshotStage> pipelineSnapshot;
  final List<CrmSourceStat> sources;
  final List<CrmOwnerStat> owners;
  final int wonCount;
  final int lostCount;
  final int todayTasksTotal;
  final List<Map<String, dynamic>> todayTasksItems;
  final int pendingFollowUpsTotal;
  final List<Map<String, dynamic>> pendingFollowUpsItems;

  const CrmDashboardData({
    required this.kpis,
    this.pipelineId,
    this.pipelineName,
    this.periodFrom,
    this.periodTo,
    this.funnel = const [],
    this.pipelineSnapshot = const [],
    this.sources = const [],
    this.owners = const [],
    this.wonCount = 0,
    this.lostCount = 0,
    this.todayTasksTotal = 0,
    this.todayTasksItems = const [],
    this.pendingFollowUpsTotal = 0,
    this.pendingFollowUpsItems = const [],
  });

  factory CrmDashboardData.fromJson(Map<String, dynamic> json) {
    final kpisMap = _asMap(json['kpis']);
    final pipelineMap = _asMap(json['pipeline']);
    final periodMap = _asMap(json['period']);
    final wonLostMap = _asMap(json['won_lost']);
    final todayTasksMap = _asMap(json['today_tasks']);
    final followUpsMap = _asMap(json['pending_follow_ups']);

    return CrmDashboardData(
      kpis: CrmDashboardKpis.fromJson(kpisMap),
      pipelineId: pipelineMap['id']?.toString(),
      pipelineName: pipelineMap['name']?.toString(),
      periodFrom: periodMap['from']?.toString(),
      periodTo: periodMap['to']?.toString(),
      funnel: _asMapList(json['funnel'])
          .map(CrmFunnelStage.fromJson)
          .toList(),
      pipelineSnapshot: _asMapList(json['pipeline_snapshot'])
          .map(CrmPipelineSnapshotStage.fromJson)
          .toList(),
      sources: _asMapList(json['sources'])
          .map(CrmSourceStat.fromJson)
          .toList(),
      owners: _asMapList(json['owners'])
          .map(CrmOwnerStat.fromJson)
          .toList(),
      wonCount: asInt(wonLostMap['won']),
      lostCount: asInt(wonLostMap['lost']),
      todayTasksTotal: asInt(todayTasksMap['total']),
      todayTasksItems: _asMapList(todayTasksMap['items']),
      pendingFollowUpsTotal: asInt(followUpsMap['total']),
      pendingFollowUpsItems: _asMapList(followUpsMap['items']),
    );
  }
}

/// Parses either a nested `{ value, previous, change_pct }` metric map or a plain scalar.
class CrmKpiMetric {
  final double value;
  final double previous;
  final double? changePct;

  const CrmKpiMetric({
    this.value = 0,
    this.previous = 0,
    this.changePct,
  });

  factory CrmKpiMetric.fromDynamic(dynamic raw) {
    if (raw is Map) {
      final map = Map<String, dynamic>.from(raw);
      return CrmKpiMetric(
        value: _asDouble(map['value']),
        previous: _asDouble(map['previous']),
        changePct: map['change_pct'] == null ? null : _asDouble(map['change_pct']),
      );
    }
    return CrmKpiMetric(value: _asDouble(raw));
  }

  int get intValue => value.round();

  String trendLabel() {
    if (changePct == null) return 'No data last period';
    final pct = changePct!;
    final prefix = pct > 0 ? '+' : '';
    final formatted =
        pct == pct.roundToDouble() ? pct.toInt().toString() : pct.toStringAsFixed(1);
    return '$prefix$formatted% vs previous';
  }
}

class CrmDashboardKpis {
  final int newDeals;
  final int newDealsPrevious;
  final double? newDealsChangePct;
  final int openDeals;
  final int wonDeals;
  final double? wonDealsChangePct;
  final int lostDeals;
  final int wonRevenuePaise;
  final double? wonRevenueChangePct;
  final int newPipelineValuePaise;
  final int openValuePaise;
  final int overdueDeals;
  final double conversionRate;
  final double avgCycleDays;

  const CrmDashboardKpis({
    this.newDeals = 0,
    this.newDealsPrevious = 0,
    this.newDealsChangePct,
    this.openDeals = 0,
    this.wonDeals = 0,
    this.wonDealsChangePct,
    this.lostDeals = 0,
    this.wonRevenuePaise = 0,
    this.wonRevenueChangePct,
    this.newPipelineValuePaise = 0,
    this.openValuePaise = 0,
    this.overdueDeals = 0,
    this.conversionRate = 0,
    this.avgCycleDays = 0,
  });

  String get newDealsTrend =>
      CrmKpiMetric(value: newDeals.toDouble(), changePct: newDealsChangePct)
          .trendLabel();

  String get wonDealsTrend =>
      CrmKpiMetric(value: wonDeals.toDouble(), changePct: wonDealsChangePct)
          .trendLabel();

  String get wonRevenueTrend => CrmKpiMetric(
        value: wonRevenuePaise.toDouble(),
        changePct: wonRevenueChangePct,
      ).trendLabel();

  factory CrmDashboardKpis.fromJson(Map<String, dynamic> json) {
    final newDealsMetric = CrmKpiMetric.fromDynamic(json['new_deals']);
    final wonDealsMetric = CrmKpiMetric.fromDynamic(json['won_deals']);
    final lostDealsMetric = CrmKpiMetric.fromDynamic(json['lost_deals']);
    final wonRevMetric = CrmKpiMetric.fromDynamic(json['won_revenue_paise']);
    final convMetric = CrmKpiMetric.fromDynamic(json['conversion_rate']);

    return CrmDashboardKpis(
      newDeals: newDealsMetric.intValue,
      newDealsPrevious: newDealsMetric.previous.round(),
      newDealsChangePct: newDealsMetric.changePct,
      openDeals: asInt(json['open_deals']),
      wonDeals: wonDealsMetric.intValue,
      wonDealsChangePct: wonDealsMetric.changePct,
      lostDeals: lostDealsMetric.intValue,
      wonRevenuePaise: wonRevMetric.intValue,
      wonRevenueChangePct: wonRevMetric.changePct,
      newPipelineValuePaise: asInt(json['new_pipeline_value_paise']),
      openValuePaise: asInt(json['open_value_paise']),
      overdueDeals: asInt(json['overdue_deals']),
      conversionRate: convMetric.value,
      avgCycleDays: _asDouble(json['avg_cycle_days']),
    );
  }
}

class CrmFunnelStage {
  final String? stageId;
  final String name;
  final String? color;
  final String stageType;
  final int reached;
  final double pctOfFirst;
  final double stepConversion;

  const CrmFunnelStage({
    this.stageId,
    required this.name,
    this.color,
    this.stageType = 'open',
    this.reached = 0,
    this.pctOfFirst = 0,
    this.stepConversion = 0,
  });

  factory CrmFunnelStage.fromJson(Map<String, dynamic> json) {
    return CrmFunnelStage(
      stageId: json['stage_id']?.toString(),
      name: json['name']?.toString() ?? '',
      color: json['color']?.toString(),
      stageType: json['stage_type']?.toString() ?? 'open',
      reached: asInt(json['reached']),
      pctOfFirst: _asDouble(json['pct_of_first']),
      stepConversion: _asDouble(json['step_conversion']),
    );
  }
}

class CrmPipelineSnapshotStage {
  final String id;
  final String name;
  final String stageType;
  final int count;
  final int valuePaise;
  final List<CrmSnapshotDeal> deals;

  const CrmPipelineSnapshotStage({
    required this.id,
    required this.name,
    this.stageType = 'open',
    this.count = 0,
    this.valuePaise = 0,
    this.deals = const [],
  });

  factory CrmPipelineSnapshotStage.fromJson(Map<String, dynamic> json) {
    final stageMap = _asMap(json['stage']);
    return CrmPipelineSnapshotStage(
      id: stageMap['id']?.toString() ?? '',
      name: stageMap['name']?.toString() ?? '',
      stageType: stageMap['stage_type']?.toString() ?? 'open',
      count: asInt(json['count']),
      valuePaise: asInt(json['value_paise']),
      deals: _asMapList(json['deals'])
          .map(CrmSnapshotDeal.fromJson)
          .toList(),
    );
  }
}

class CrmSnapshotDeal {
  final String id;
  final String title;
  final String? contactName;
  final int valuePaise;
  final String? channel;

  const CrmSnapshotDeal({
    required this.id,
    required this.title,
    this.contactName,
    this.valuePaise = 0,
    this.channel,
  });

  factory CrmSnapshotDeal.fromJson(Map<String, dynamic> json) {
    return CrmSnapshotDeal(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Untitled deal',
      contactName: json['contact_name']?.toString(),
      valuePaise: asInt(json['value_paise']),
      channel: json['channel']?.toString(),
    );
  }
}

class CrmSourceStat {
  final String label;
  final int deals;
  final int wonCount;
  final int lostCount;
  final int valuePaise;
  final int wonValuePaise;
  final double winRate;

  const CrmSourceStat({
    required this.label,
    this.deals = 0,
    this.wonCount = 0,
    this.lostCount = 0,
    this.valuePaise = 0,
    this.wonValuePaise = 0,
    this.winRate = 0,
  });

  String get displayLabel {
    final cleaned = label.replaceAll('_', ' ').trim();
    if (cleaned.isEmpty) return 'Unknown';
    return cleaned
        .split(' ')
        .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }

  factory CrmSourceStat.fromJson(Map<String, dynamic> json) {
    return CrmSourceStat(
      label: json['label']?.toString() ?? 'Unknown',
      deals: asInt(json['deals']),
      wonCount: asInt(json['won_count']),
      lostCount: asInt(json['lost_count']),
      valuePaise: asInt(json['value_paise']),
      wonValuePaise: asInt(json['won_value_paise']),
      winRate: _asDouble(json['win_rate']),
    );
  }
}

class CrmOwnerStat {
  final String? ownerId;
  final String ownerName;
  final int deals;
  final int openCount;
  final int wonCount;
  final int lostCount;
  final int wonValuePaise;
  final double winRate;
  final int activities;

  const CrmOwnerStat({
    this.ownerId,
    required this.ownerName,
    this.deals = 0,
    this.openCount = 0,
    this.wonCount = 0,
    this.lostCount = 0,
    this.wonValuePaise = 0,
    this.winRate = 0,
    this.activities = 0,
  });

  factory CrmOwnerStat.fromJson(Map<String, dynamic> json) {
    return CrmOwnerStat(
      ownerId: json['owner_id']?.toString(),
      ownerName: json['owner_name']?.toString() ?? 'Unassigned',
      deals: asInt(json['deals']),
      openCount: asInt(json['open_count']),
      wonCount: asInt(json['won_count']),
      lostCount: asInt(json['lost_count']),
      wonValuePaise: asInt(json['won_value_paise']),
      winRate: _asDouble(json['win_rate']),
      activities: asInt(json['activities']),
    );
  }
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

double _asDouble(dynamic value) {
  if (value is num) return value.toDouble();
  return double.tryParse(value?.toString() ?? '') ?? 0;
}
