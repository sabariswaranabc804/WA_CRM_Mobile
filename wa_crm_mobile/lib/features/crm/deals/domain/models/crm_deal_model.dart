import 'package:wa_crm_mobile/core/utils/json_utils.dart';

class CrmPipelineStage {
  final String id;
  final String name;
  final String stageType;
  final int probability;
  final int? slaHours;
  final String? color;
  final int sortOrder;

  const CrmPipelineStage({
    required this.id,
    required this.name,
    this.stageType = 'open',
    this.probability = 0,
    this.slaHours,
    this.color,
    this.sortOrder = 0,
  });

  factory CrmPipelineStage.fromJson(Map<String, dynamic> json) {
    return CrmPipelineStage(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      stageType: json['stage_type']?.toString() ?? 'open',
      probability: asInt(json['probability']),
      slaHours: json['sla_hours'] == null ? null : asInt(json['sla_hours']),
      color: json['color']?.toString(),
      sortOrder: asInt(json['sort_order'] ?? json['position']),
    );
  }
}

class CrmPipeline {
  final String id;
  final String name;
  final String? industryKey;
  final bool isDefault;
  final int leadCount;
  final List<CrmPipelineStage> stages;

  const CrmPipeline({
    required this.id,
    required this.name,
    this.industryKey,
    this.isDefault = false,
    this.leadCount = 0,
    this.stages = const [],
  });

  bool get isFinance =>
      (industryKey ?? '').toLowerCase() == 'finance' ||
      name.toLowerCase().contains('finance');

  factory CrmPipeline.fromJson(Map<String, dynamic> json) {
    final rawStages = json['stages'];
    final stages = rawStages is List
        ? rawStages
            .whereType<Map>()
            .map((m) => CrmPipelineStage.fromJson(Map<String, dynamic>.from(m)))
            .toList()
        : const <CrmPipelineStage>[];
    return CrmPipeline(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Pipeline',
      industryKey: json['industry_key']?.toString(),
      isDefault: json['is_default'] == true,
      leadCount: asInt(json['lead_count']),
      stages: stages,
    );
  }
}

class CrmDeal {
  final String id;
  final String title;
  final String? contactId;
  final String? contactName;
  final String? contactPhone;
  final String? contactEmail;
  final String? pipelineId;
  final String? pipelineName;
  final String? stageId;
  final String? stageName;
  final String? stageType;
  final String status;
  final String? priority;
  final String? source;
  final String? ownerId;
  final String? ownerName;
  final int valuePaise;
  final String? lostReason;
  final String? expectedCloseDate;
  final String? nextFollowUpAt;
  final String? stageEnteredAt;
  final String? createdAt;
  final Map<String, dynamic> attributes;

  const CrmDeal({
    required this.id,
    required this.title,
    this.contactId,
    this.contactName,
    this.contactPhone,
    this.contactEmail,
    this.pipelineId,
    this.pipelineName,
    this.stageId,
    this.stageName,
    this.stageType,
    this.status = 'open',
    this.priority,
    this.source,
    this.ownerId,
    this.ownerName,
    this.valuePaise = 0,
    this.lostReason,
    this.expectedCloseDate,
    this.nextFollowUpAt,
    this.stageEnteredAt,
    this.createdAt,
    this.attributes = const {},
  });

  String get displayTitle => title.trim().isNotEmpty
      ? title.trim()
      : (contactName?.trim().isNotEmpty == true ? contactName! : 'Deal #$id');

  factory CrmDeal.fromJson(Map<String, dynamic> json) {
    final attrs = json['attributes'];
    return CrmDeal(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      contactId: json['contact_id']?.toString(),
      contactName: json['contact_name']?.toString() ?? json['name']?.toString(),
      contactPhone:
          json['contact_phone']?.toString() ?? json['phone']?.toString(),
      contactEmail:
          json['contact_email']?.toString() ?? json['email']?.toString(),
      pipelineId: json['pipeline_id']?.toString(),
      pipelineName: json['pipeline_name']?.toString(),
      stageId: json['stage_id']?.toString(),
      stageName: json['stage_name']?.toString(),
      stageType: json['stage_type']?.toString(),
      status: json['status']?.toString() ?? 'open',
      priority: json['priority']?.toString(),
      source: json['source']?.toString(),
      ownerId: json['owner_id']?.toString(),
      ownerName: json['owner_name']?.toString(),
      valuePaise: asInt(json['value_paise'] ?? json['estimated_value_paise']),
      lostReason: json['lost_reason']?.toString(),
      expectedCloseDate: json['expected_close_date']?.toString(),
      nextFollowUpAt:
          json['next_follow_up_at']?.toString() ??
          json['next_action_at']?.toString(),
      stageEnteredAt: json['stage_entered_at']?.toString(),
      createdAt: json['created_at']?.toString(),
      attributes: attrs is Map ? Map<String, dynamic>.from(attrs) : const {},
    );
  }
}

class CrmBoardColumn {
  final CrmPipelineStage stage;
  final int count;
  final int valuePaise;
  final List<CrmDeal> deals;

  const CrmBoardColumn({
    required this.stage,
    this.count = 0,
    this.valuePaise = 0,
    this.deals = const [],
  });

  factory CrmBoardColumn.fromJson(Map<String, dynamic> json) {
    final stageMap = json['stage'] is Map
        ? Map<String, dynamic>.from(json['stage'] as Map)
        : <String, dynamic>{};
    final rawLeads = json['leads'];
    final deals = rawLeads is List
        ? rawLeads
            .whereType<Map>()
            .map((m) => CrmDeal.fromJson(Map<String, dynamic>.from(m)))
            .toList()
        : const <CrmDeal>[];
    return CrmBoardColumn(
      stage: CrmPipelineStage.fromJson(stageMap),
      count: asInt(json['count']),
      valuePaise: asInt(json['value_paise']),
      deals: deals,
    );
  }
}

class CrmDealStats {
  final int openCount;
  final int wonThisMonth;
  final int lostThisMonth;
  final int openValuePaise;
  final int overdueCount;
  final double conversionRate;

  const CrmDealStats({
    this.openCount = 0,
    this.wonThisMonth = 0,
    this.lostThisMonth = 0,
    this.openValuePaise = 0,
    this.overdueCount = 0,
    this.conversionRate = 0,
  });

  factory CrmDealStats.fromJson(Map<String, dynamic> json) {
    final rawRate = json['conversion_rate'];
    final rate = rawRate is num
        ? rawRate.toDouble()
        : double.tryParse(rawRate?.toString() ?? '') ?? 0;
    return CrmDealStats(
      openCount: asInt(json['open_count']),
      wonThisMonth: asInt(json['won_count_this_month']),
      lostThisMonth: asInt(json['lost_count_this_month']),
      openValuePaise: asInt(json['open_value_paise']),
      overdueCount: asInt(json['overdue_count']),
      conversionRate: rate,
    );
  }
}

class CrmDealActivity {
  final String id;
  final String type;
  final String? body;
  final String? userName;
  final String? createdAt;

  const CrmDealActivity({
    required this.id,
    this.type = 'note',
    this.body,
    this.userName,
    this.createdAt,
  });

  factory CrmDealActivity.fromJson(Map<String, dynamic> json) {
    return CrmDealActivity(
      id: json['id']?.toString() ?? '',
      type: json['type']?.toString() ??
          json['activity_type']?.toString() ??
          'note',
      body: json['body']?.toString() ??
          json['description']?.toString() ??
          json['notes']?.toString(),
      userName: json['user_name']?.toString() ??
          json['actor_name']?.toString() ??
          json['created_by_name']?.toString(),
      createdAt: json['created_at']?.toString(),
    );
  }
}

class CrmDealTask {
  final String id;
  final String title;
  final String? type;
  final String status;
  final String? dueAt;

  const CrmDealTask({
    required this.id,
    required this.title,
    this.type,
    this.status = 'open',
    this.dueAt,
  });

  factory CrmDealTask.fromJson(Map<String, dynamic> json) {
    return CrmDealTask(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? json['notes']?.toString() ?? 'Task',
      type: json['task_type']?.toString() ?? json['type']?.toString(),
      status: json['status']?.toString() ?? 'open',
      dueAt: json['due_at']?.toString(),
    );
  }
}
