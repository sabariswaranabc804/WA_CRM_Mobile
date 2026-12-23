import 'package:wa_crm_mobile/core/utils/json_utils.dart';

class CrmLookupItem {
  final String key;
  final String label;
  final bool active;
  final bool builtIn;

  const CrmLookupItem({
    required this.key,
    required this.label,
    this.active = true,
    this.builtIn = false,
  });

  CrmLookupItem copyWith({String? label, bool? active}) => CrmLookupItem(
        key: key,
        label: label ?? this.label,
        active: active ?? this.active,
        builtIn: builtIn,
      );

  Map<String, dynamic> toJson() => {
        'key': key,
        'label': label,
        'active': active,
        'built_in': builtIn,
      };

  factory CrmLookupItem.fromDynamic(dynamic raw) {
    if (raw is Map) {
      final m = Map<String, dynamic>.from(raw);
      return CrmLookupItem(
        key: m['key']?.toString() ?? '',
        label: m['label']?.toString() ?? m['name']?.toString() ?? '',
        active: m['active'] != false,
        builtIn: m['built_in'] == true,
      );
    }
    final s = raw?.toString() ?? '';
    return CrmLookupItem(key: s, label: s);
  }
}

class CrmSettingsData {
  final List<String> leadSources;
  final List<CrmLookupItem> leadSourceItems;
  final Map<String, String> leadStatusLabels;
  final List<String> lostReasons;
  final List<String> unqualifiedReasons;
  final List<String> documentCategories;
  final List<CrmLookupItem> documentCategoryItems;
  final String? chatbotRouting;
  final String? adsRouting;

  const CrmSettingsData({
    this.leadSources = const [],
    this.leadSourceItems = const [],
    this.leadStatusLabels = const {},
    this.lostReasons = const [],
    this.unqualifiedReasons = const [],
    this.documentCategories = const [],
    this.documentCategoryItems = const [],
    this.chatbotRouting,
    this.adsRouting,
  });

  factory CrmSettingsData.fromJson(Map<String, dynamic> json) {
    List<String> strList(String key) {
      final raw = json[key];
      if (raw is! List) return const [];
      return raw
          .map((e) => e is Map ? (e['label'] ?? e['name'] ?? e['value']) : e)
          .where((e) => e != null && '$e'.trim().isNotEmpty)
          .map((e) => '$e'.trim())
          .toList();
    }

    List<CrmLookupItem> lookupList(String key) {
      final raw = json[key];
      if (raw is! List) return const [];
      return raw
          .map(CrmLookupItem.fromDynamic)
          .where((i) => i.key.isNotEmpty || i.label.isNotEmpty)
          .toList();
    }

    final statusLabels = <String, String>{};
    final rawStatus = json['lead_status_labels'];
    if (rawStatus is Map) {
      rawStatus.forEach((k, v) {
        statusLabels[k.toString()] = v?.toString() ?? k.toString();
      });
    }

    final routing = json['enquiry_routing'] is Map
        ? Map<String, dynamic>.from(json['enquiry_routing'] as Map)
        : const <String, dynamic>{};

    final srcItems = lookupList('lead_sources');
    final docItems = lookupList('document_categories');

    return CrmSettingsData(
      leadSources: srcItems.map((e) => e.label).toList(),
      leadSourceItems: srcItems,
      leadStatusLabels: statusLabels,
      lostReasons: strList('lost_reasons'),
      unqualifiedReasons: strList('unqualified_reasons'),
      documentCategories: docItems.map((e) => e.label).toList(),
      documentCategoryItems: docItems,
      chatbotRouting: routing['chatbot']?.toString(),
      adsRouting: routing['ads']?.toString(),
    );
  }
}

class CrmAssignmentRule {
  final String id;
  final String name;
  final String? pipelineId;
  final String strategy;
  final bool isActive;
  final int priority;
  final List<Map<String, dynamic>> conditions;
  final List<int> targetUserIds;
  final String? targetTeamId;

  const CrmAssignmentRule({
    required this.id,
    required this.name,
    this.pipelineId,
    this.strategy = 'round_robin',
    this.isActive = true,
    this.priority = 0,
    this.conditions = const [],
    this.targetUserIds = const [],
    this.targetTeamId,
  });

  factory CrmAssignmentRule.fromJson(Map<String, dynamic> json) {
    final rawTargets = json['target_user_ids'];
    final targets = rawTargets is List
        ? rawTargets.map((e) => asInt(e)).where((i) => i > 0).toList()
        : const <int>[];
    final rawCond = json['conditions'];
    final conds = rawCond is List
        ? rawCond
            .whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList()
        : const <Map<String, dynamic>>[];
    return CrmAssignmentRule(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Rule',
      pipelineId: json['pipeline_id']?.toString(),
      strategy: json['strategy']?.toString() ?? 'round_robin',
      isActive: json['is_active'] != false,
      priority: asInt(json['priority']),
      conditions: conds,
      targetUserIds: targets,
      targetTeamId: json['target_team_id']?.toString(),
    );
  }
}

class CrmTeamItem {
  final String id;
  final String name;
  final String? managerUserId;
  final String? managerName;
  final int memberCount;
  final List<String> memberIds;

  const CrmTeamItem({
    required this.id,
    required this.name,
    this.managerUserId,
    this.managerName,
    this.memberCount = 0,
    this.memberIds = const [],
  });

  factory CrmTeamItem.fromJson(Map<String, dynamic> json) {
    final rawIds = json['member_ids'];
    final ids = rawIds is List
        ? rawIds.map((e) => e.toString()).where((s) => s.isNotEmpty).toList()
        : const <String>[];
    return CrmTeamItem(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Team',
      managerUserId: json['manager_user_id']?.toString(),
      managerName: json['manager_name']?.toString(),
      memberCount: asInt(json['member_count']),
      memberIds: ids,
    );
  }
}
