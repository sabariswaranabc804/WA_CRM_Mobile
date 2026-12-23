/// Typed request models for CRM Activities mutations (`ACTIVITIES_MODULE_REPORT.md`).
class SaveCrmTaskParams {
  final String title;
  final String? description;
  final String type;
  final String priority;
  final String? dueAt;
  final String? assignedTo;
  final String? leadId;

  const SaveCrmTaskParams({
    required this.title,
    this.description,
    this.type = 'follow_up',
    this.priority = 'medium',
    this.dueAt,
    this.assignedTo,
    this.leadId,
  });

  Map<String, dynamic> toJson({bool includeLeadId = true}) {
    final parsedOwner = assignedTo != null ? int.tryParse(assignedTo!) : null;
    final parsedLead = leadId != null ? int.tryParse(leadId!) : null;
    return {
      'title': title.trim(),
      'description':
          (description == null || description!.trim().isEmpty)
              ? null
              : description!.trim(),
      'type': type,
      'priority': priority,
      'due_at': (dueAt == null || dueAt!.isEmpty) ? null : dueAt,
      'assigned_to': parsedOwner,
      if (includeLeadId) 'lead_id': parsedLead,
    };
  }
}

class BookMeetingParams {
  final String title;
  final String? description;
  final String startsAt;
  final int durationMinutes;
  final String inviteeTimezone;
  final String? leadId;

  const BookMeetingParams({
    required this.title,
    this.description,
    required this.startsAt,
    this.durationMinutes = 30,
    this.inviteeTimezone = 'Asia/Kolkata',
    this.leadId,
  });

  Map<String, dynamic> toJson() {
    final parsedLead = leadId != null ? int.tryParse(leadId!) : null;
    return {
      'title': title.trim(),
      'description':
          (description == null || description!.trim().isEmpty)
              ? null
              : description!.trim(),
      'starts_at': startsAt,
      'duration_minutes': durationMinutes,
      'invitee_timezone': inviteeTimezone,
      'conference': 'auto',
      'lead_id': ?parsedLead,
    };
  }
}

class LogCallParams {
  final String leadId;
  final String direction; // inbound | outbound
  final String outcome; // connected | no_answer | busy | voicemail | wrong_number
  final double durationMinutes;
  final String? notes;

  const LogCallParams({
    required this.leadId,
    this.direction = 'outbound',
    this.outcome = 'connected',
    this.durationMinutes = 0,
    this.notes,
  });

  Map<String, dynamic> toJson() => {
        'lead_id': int.tryParse(leadId) ?? leadId,
        'direction': direction,
        'outcome': outcome,
        'duration_minutes': outcome == 'connected' ? durationMinutes : 0,
        'notes': (notes == null || notes!.trim().isEmpty) ? null : notes!.trim(),
      };
}
