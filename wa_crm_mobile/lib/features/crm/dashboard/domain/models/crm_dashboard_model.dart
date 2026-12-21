import 'package:wa_crm_mobile/core/utils/json_utils.dart';

class CrmDashboardData {
  final CrmDashboardKpis kpis;
  final String? pipelineName;
  final List<CrmFunnelStage> funnel;
  final List<CrmSourceStat> sources;
  final List<CrmOwnerStat> owners;
  final int wonCount;
  final int lostCount;
  final int todayTasksTotal;
  final int pendingFollowUpsTotal;

  const CrmDashboardData({
    required this.kpis,
    this.pipelineName,
    this.funnel = const [],
    this.sources = const [],
    this.owners = const [],
    this.wonCount = 0,
    this.lostCount = 0,
    this.todayTasksTotal = 0,
    this.pendingFollowUpsTotal = 0,
  });

  factory CrmDashboardData.fromJson(Map<String, dynamic> json) {
    final kpisMap = _asMap(json['kpis']);
    final pipelineMap = _asMap(json['pipeline']);
    final wonLostMap = _asMap(json['won_lost']);
    final todayTasksMap = _asMap(json['today_tasks']);
    final followUpsMap = _asMap(json['pending_follow_ups']);

    return CrmDashboardData(
      kpis: CrmDashboardKpis.fromJson(kpisMap),
      pipelineName: pipelineMap['name']?.toString(),
      funnel: _asMapList(json['funnel'])
          .map(CrmFunnelStage.fromJson)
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
      pendingFollowUpsTotal: asInt(followUpsMap['total']),
    );
  }
}

class CrmDashboardKpis {
  final int newDeals;
  final int openDeals;
  final int wonDeals;
  final int lostDeals;
  final int wonRevenuePaise;
  final int openValuePaise;
  final int overdueDeals;
  final double conversionRate;
  final double avgCycleDays;

  const CrmDashboardKpis({
    this.newDeals = 0,
    this.openDeals = 0,
    this.wonDeals = 0,
    this.lostDeals = 0,
    this.wonRevenuePaise = 0,
    this.openValuePaise = 0,
    this.overdueDeals = 0,
    this.conversionRate = 0,
    this.avgCycleDays = 0,
  });

  factory CrmDashboardKpis.fromJson(Map<String, dynamic> json) {
    return CrmDashboardKpis(
      newDeals: asInt(json['new_deals']),
      openDeals: asInt(json['open_deals']),
      wonDeals: asInt(json['won_deals']),
      lostDeals: asInt(json['lost_deals']),
      wonRevenuePaise: asInt(json['won_revenue_paise']),
      openValuePaise: asInt(json['open_value_paise']),
      overdueDeals: asInt(json['overdue_deals']),
      conversionRate: _asDouble(json['conversion_rate']),
      avgCycleDays: _asDouble(json['avg_cycle_days']),
    );
  }
}

class CrmFunnelStage {
  final String name;
  final String? color;
  final int reached;
  final double pctOfFirst;

  const CrmFunnelStage({
    required this.name,
    this.color,
    this.reached = 0,
    this.pctOfFirst = 0,
  });

  factory CrmFunnelStage.fromJson(Map<String, dynamic> json) {
    return CrmFunnelStage(
      name: json['name']?.toString() ?? '',
      color: json['color']?.toString(),
      reached: asInt(json['reached']),
      pctOfFirst: _asDouble(json['pct_of_first']),
    );
  }
}

class CrmSourceStat {
  final String label;
  final int deals;
  final int wonCount;
  final int valuePaise;

  const CrmSourceStat({
    required this.label,
    this.deals = 0,
    this.wonCount = 0,
    this.valuePaise = 0,
  });

  factory CrmSourceStat.fromJson(Map<String, dynamic> json) {
    return CrmSourceStat(
      label: json['label']?.toString() ?? 'Unknown',
      deals: asInt(json['deals']),
      wonCount: asInt(json['won_count']),
      valuePaise: asInt(json['value_paise']),
    );
  }
}

class CrmOwnerStat {
  final String ownerName;
  final int deals;
  final int wonCount;
  final int wonValuePaise;
  final double winRate;

  const CrmOwnerStat({
    required this.ownerName,
    this.deals = 0,
    this.wonCount = 0,
    this.wonValuePaise = 0,
    this.winRate = 0,
  });

  factory CrmOwnerStat.fromJson(Map<String, dynamic> json) {
    return CrmOwnerStat(
      ownerName: json['owner_name']?.toString() ?? 'Unassigned',
      deals: asInt(json['deals']),
      wonCount: asInt(json['won_count']),
      wonValuePaise: asInt(json['won_value_paise']),
      winRate: _asDouble(json['win_rate']),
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
