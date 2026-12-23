import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';

/// Typed request model for `POST /api/v1/leads` (Create Deal).
class CreateCrmDealParams {
  final String? contactId;
  final String? name;
  final String? email;
  final String? phone;
  final String title;
  final String pipelineId;
  final String? stageId;
  final int valuePaise;
  final String priority;
  final String source;
  final String? expectedCloseDate;
  final String? ownerId;
  final Map<String, dynamic> attributes;

  const CreateCrmDealParams({
    this.contactId,
    this.name,
    this.email,
    this.phone,
    required this.title,
    required this.pipelineId,
    this.stageId,
    this.valuePaise = 0,
    this.priority = 'medium',
    this.source = 'manual',
    this.expectedCloseDate,
    this.ownerId,
    this.attributes = const {},
  });

  Map<String, dynamic> toJson() {
    final parsedContactId =
        contactId != null ? int.tryParse(contactId!) : null;
    final parsedPipelineId = int.tryParse(pipelineId);
    final parsedStageId = stageId != null ? int.tryParse(stageId!) : null;
    final parsedOwnerId = ownerId != null ? int.tryParse(ownerId!) : null;

    return {
      'contact_id': ?parsedContactId,
      if (name != null && name!.trim().isNotEmpty) 'name': name!.trim(),
      if (email != null && email!.trim().isNotEmpty) 'email': email!.trim(),
      if (phone != null && phone!.trim().isNotEmpty) 'phone': phone!.trim(),
      'title': title.trim(),
      'pipeline_id': parsedPipelineId ?? pipelineId,
      if (stageId != null && stageId!.isNotEmpty)
        'stage_id': parsedStageId ?? stageId,
      'value_paise': valuePaise,
      'priority': priority,
      'source': source,
      if (expectedCloseDate != null && expectedCloseDate!.isNotEmpty)
        'expected_close_date': expectedCloseDate,
      if (ownerId != null && ownerId!.isNotEmpty)
        'owner_id': parsedOwnerId ?? ownerId,
      if (attributes.isNotEmpty) 'attributes': attributes,
    };
  }
}

/// Typed request model for `PATCH /api/v1/leads/:id` (Edit / Move / Assign / Close).
class UpdateCrmDealParams {
  final Map<String, dynamic> _changes;

  const UpdateCrmDealParams(this._changes);

  factory UpdateCrmDealParams.moveStage(String stageId) => UpdateCrmDealParams({
        'stage_id': int.tryParse(stageId) ?? stageId,
      });

  factory UpdateCrmDealParams.assignOwner(String? ownerId) =>
      UpdateCrmDealParams({
        'owner_id': (ownerId == null || ownerId.isEmpty)
            ? null
            : (int.tryParse(ownerId) ?? ownerId),
      });

  factory UpdateCrmDealParams.markWon() =>
      const UpdateCrmDealParams({'status': 'won'});

  factory UpdateCrmDealParams.markLost({String? reason}) => UpdateCrmDealParams({
        'status': 'lost',
        if (reason != null && reason.trim().isNotEmpty)
          'lost_reason': reason.trim(),
      });

  factory UpdateCrmDealParams.diff({
    required CrmDeal original,
    required CreateCrmDealParams next,
  }) {
    final diff = <String, dynamic>{};
    if (next.title.trim() != original.title.trim()) {
      diff['title'] = next.title.trim();
    }
    if (next.pipelineId != (original.pipelineId ?? '')) {
      diff['pipeline_id'] = int.tryParse(next.pipelineId) ?? next.pipelineId;
    }
    if ((next.stageId ?? '') != (original.stageId ?? '')) {
      if (next.stageId != null && next.stageId!.isNotEmpty) {
        diff['stage_id'] = int.tryParse(next.stageId!) ?? next.stageId;
      }
    }
    if (next.valuePaise != original.valuePaise) {
      diff['value_paise'] = next.valuePaise;
    }
    if (next.priority != (original.priority ?? 'medium')) {
      diff['priority'] = next.priority;
    }
    if (next.source != (original.source ?? 'manual')) {
      diff['source'] = next.source;
    }
    if ((next.expectedCloseDate ?? '') != (original.expectedCloseDate ?? '')) {
      diff['expected_close_date'] = next.expectedCloseDate;
    }
    if ((next.ownerId ?? '') != (original.ownerId ?? '')) {
      diff['owner_id'] = (next.ownerId == null || next.ownerId!.isEmpty)
          ? null
          : (int.tryParse(next.ownerId!) ?? next.ownerId);
    }
    if (next.attributes.isNotEmpty) {
      diff['attributes'] = next.attributes;
    }
    return UpdateCrmDealParams(diff);
  }

  bool get isEmpty => _changes.isEmpty;

  Map<String, dynamic> toJson() => Map<String, dynamic>.unmodifiable(_changes);
}

/// Typed request model for `POST /api/v1/leads/:id/activities`.
class CreateDealActivityParams {
  final String type; // note | call | meeting
  final String body;

  const CreateDealActivityParams({required this.type, required this.body});

  Map<String, dynamic> toJson() => {'type': type, 'body': body.trim()};
}

/// Typed request model for `POST /api/v1/leads/:id/tasks`.
class CreateDealTaskParams {
  final String title;
  final String taskType;
  final String? dueAt;

  const CreateDealTaskParams({
    required this.title,
    this.taskType = 'follow_up',
    this.dueAt,
  });

  Map<String, dynamic> toJson() => {
        'title': title.trim(),
        'task_type': taskType,
        if (dueAt != null && dueAt!.isNotEmpty) 'due_at': dueAt,
      };
}
