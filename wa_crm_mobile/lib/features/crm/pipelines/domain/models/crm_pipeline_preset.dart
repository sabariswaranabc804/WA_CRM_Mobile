import 'package:wa_crm_mobile/core/utils/json_utils.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';

/// Industry preset returned by `GET /api/v1/pipelines/presets`.
class CrmPipelinePreset {
  final String key;
  final String label;
  final String description;
  final List<String> stageNames;
  final List<String> fieldLabels;

  const CrmPipelinePreset({
    required this.key,
    required this.label,
    this.description = '',
    this.stageNames = const [],
    this.fieldLabels = const [],
  });

  factory CrmPipelinePreset.fromJson(Map<String, dynamic> json) {
    final rawStages = json['stages'];
    final stages = rawStages is List
        ? rawStages
            .whereType<Map>()
            .map((s) => s['name']?.toString() ?? '')
            .where((n) => n.isNotEmpty)
            .toList()
        : const <String>[];

    final rawFields = json['fields'] ?? json['industry_fields'];
    final fields = rawFields is List
        ? rawFields
            .map((f) {
              if (f is Map) {
                return f['label']?.toString() ?? f['key']?.toString() ?? '';
              }
              return f.toString();
            })
            .where((n) => n.isNotEmpty)
            .toList()
        : const <String>[];

    return CrmPipelinePreset(
      key: json['key']?.toString() ?? json['industry_key']?.toString() ?? '',
      label: json['label']?.toString() ?? json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      stageNames: stages,
      fieldLabels: fields,
    );
  }
}

/// Editable draft stage used by the Pipeline Stage Editor (`PUT /pipelines/:id/stages`).
class CrmEditableStage {
  final String? id;
  final String? stageKey;
  final String name;
  final String stageType; // open | won | lost
  final int probability;
  final int? slaHours;
  final String? color;

  const CrmEditableStage({
    this.id,
    this.stageKey,
    required this.name,
    this.stageType = 'open',
    this.probability = 0,
    this.slaHours,
    this.color,
  });

  factory CrmEditableStage.fromStage(CrmPipelineStage s) => CrmEditableStage(
        id: s.id.isEmpty ? null : s.id,
        name: s.name,
        stageType: s.stageType.toLowerCase(),
        probability: s.probability,
        slaHours: s.slaHours,
        color: s.color,
      );

  CrmEditableStage copyWith({
    String? name,
    String? stageType,
    int? probability,
    int? slaHours,
    bool clearSla = false,
  }) {
    return CrmEditableStage(
      id: id,
      stageKey: stageKey,
      name: name ?? this.name,
      stageType: stageType ?? this.stageType,
      probability: probability ?? this.probability,
      slaHours: clearSla ? null : (slaHours ?? this.slaHours),
      color: color,
    );
  }

  Map<String, dynamic> toPayload(int sortOrder) {
    final slug = (id != null && stageKey != null && stageKey!.isNotEmpty)
        ? stageKey!
        : name.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_');
    return {
      if (id != null && id!.isNotEmpty) 'id': asInt(id) == 0 ? id : asInt(id),
      'stage_key': slug,
      'name': name.trim(),
      'stage_type': stageType,
      'probability': probability.clamp(0, 100),
      'sla_hours': slaHours,
      if (color != null) 'color': color,
      'sort_order': sortOrder,
      'is_active': true,
    };
  }
}
