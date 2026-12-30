import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';

/// Typed request model for `POST /api/v1/crm/leads`.
class CreateCrmLeadParams {
  final String? contactId;
  final String name;
  final String? company;
  final String? phone;
  final String? email;
  final String? industry;
  final String? location;
  final String source;
  final String status;
  final int score;
  final int estimatedValuePaise;
  final String? nextFollowUpAt;
  final String? ownerId;
  final String? notes;

  const CreateCrmLeadParams({
    this.contactId,
    required this.name,
    this.company,
    this.phone,
    this.email,
    this.industry,
    this.location,
    required this.source,
    required this.status,
    this.score = 0,
    this.estimatedValuePaise = 0,
    this.nextFollowUpAt,
    this.ownerId,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    final parsedContactId =
        contactId != null ? int.tryParse(contactId!) : null;
    final parsedOwnerId = ownerId != null ? int.tryParse(ownerId!) : null;
    return {
      'contact_id': ?parsedContactId,
      'name': name,
      'company': company,
      'phone': phone,
      'email': email,
      'industry': industry,
      'location': location,
      'source': source,
      'status': status,
      'score': score,
      'estimated_value_paise': estimatedValuePaise,
      'next_follow_up_at': nextFollowUpAt,
      if (ownerId != null && ownerId!.isNotEmpty)
        'owner_id': parsedOwnerId ?? ownerId,
      'notes': notes,
    };
  }
}

/// Typed diff request model for `PATCH /api/v1/crm/leads/:id`.
class UpdateCrmLeadParams {
  final Map<String, dynamic> _changes;

  const UpdateCrmLeadParams(this._changes);

  factory UpdateCrmLeadParams.statusOnly(String status) =>
      UpdateCrmLeadParams({'status': status});

  factory UpdateCrmLeadParams.nextFollowUpOnly(String? nextFollowUpAt) =>
      UpdateCrmLeadParams({'next_follow_up_at': nextFollowUpAt});

  factory UpdateCrmLeadParams.diff({
    required CrmLead original,
    required CreateCrmLeadParams next,
  }) {
    final diff = <String, dynamic>{};
    if (next.name != original.name) diff['name'] = next.name;
    if (next.company != original.company) diff['company'] = next.company;
    if (next.phone != original.phone && next.phone != null) {
      diff['phone'] = next.phone;
    }
    if (next.email != original.email) diff['email'] = next.email;
    if (next.industry != original.industry) diff['industry'] = next.industry;
    if (next.location != original.location) diff['location'] = next.location;
    if (next.source != original.source) diff['source'] = next.source;
    if (next.status != original.status && original.status != 'converted') {
      diff['status'] = next.status;
    }
    if (next.score != original.score) diff['score'] = next.score;
    if (next.estimatedValuePaise != (original.estimatedValuePaise ?? 0)) {
      diff['estimated_value_paise'] = next.estimatedValuePaise;
    }
    if (next.nextFollowUpAt != original.nextFollowUpAt) {
      diff['next_follow_up_at'] = next.nextFollowUpAt;
    }
    if ((next.ownerId ?? '') != (original.ownerId ?? '')) {
      diff['owner_id'] = (next.ownerId == null || next.ownerId!.isEmpty)
          ? null
          : (int.tryParse(next.ownerId!) ?? next.ownerId);
    }
    if (next.notes != original.notes) diff['notes'] = next.notes;
    return UpdateCrmLeadParams(diff);
  }

  bool get isEmpty => _changes.isEmpty;

  Map<String, dynamic> toJson() => Map<String, dynamic>.unmodifiable(_changes);
}

/// Typed request model for `POST /api/v1/crm/leads/:id/convert`.
class ConvertCrmLeadParams {
  final String pipelineId;
  final String? stageId;
  final String? title;
  final int valuePaise;
  final String? expectedCloseDate;

  const ConvertCrmLeadParams({
    required this.pipelineId,
    this.stageId,
    this.title,
    this.valuePaise = 0,
    this.expectedCloseDate,
  });

  Map<String, dynamic> toJson() => {
        'pipeline_id': int.tryParse(pipelineId) ?? pipelineId,
        if (stageId != null && stageId!.isNotEmpty)
          'stage_id': int.tryParse(stageId!) ?? stageId,
        if (title != null && title!.trim().isNotEmpty) 'title': title!.trim(),
        'value_paise': valuePaise,
        'expected_close_date': expectedCloseDate,
      };
}
