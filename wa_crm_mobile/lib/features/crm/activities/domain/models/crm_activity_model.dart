import 'package:wa_crm_mobile/core/utils/json_utils.dart';

class CrmTaskItem {
  final String id;
  final String title;
  final String? description;
  final String? taskType;
  final String priority;
  final String status;
  final String? dueAt;
  final String? completedAt;
  final String? ownerId;
  final String? ownerName;
  final String? leadId;
  final String? leadTitle;

  const CrmTaskItem({
    required this.id,
    required this.title,
    this.description,
    this.taskType,
    this.priority = 'medium',
    this.status = 'open',
    this.dueAt,
    this.completedAt,
    this.ownerId,
    this.ownerName,
    this.leadId,
    this.leadTitle,
  });

  bool get isCompleted => status.toLowerCase() == 'completed';

  factory CrmTaskItem.fromJson(Map<String, dynamic> json) {
    return CrmTaskItem(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? json['notes']?.toString() ?? 'Task',
      description: json['description']?.toString(),
      taskType: json['type']?.toString() ?? json['task_type']?.toString(),
      priority: json['priority']?.toString() ?? 'medium',
      status: json['status']?.toString() ?? 'open',
      dueAt: json['due_at']?.toString(),
      completedAt: json['completed_at']?.toString(),
      ownerId: json['assigned_to']?.toString() ?? json['owner_id']?.toString(),
      ownerName: json['owner_name']?.toString() ?? json['user_name']?.toString(),
      leadId: json['lead_id']?.toString(),
      leadTitle: json['lead_title']?.toString(),
    );
  }
}

class CrmTasksSummary {
  final int total;
  final int dueToday;
  final int upcoming;
  final int overdue;
  final int completed;
  final int thisWeek;
  final int thisMonth;

  const CrmTasksSummary({
    this.total = 0,
    this.dueToday = 0,
    this.upcoming = 0,
    this.overdue = 0,
    this.completed = 0,
    this.thisWeek = 0,
    this.thisMonth = 0,
  });

  factory CrmTasksSummary.fromJson(Map<String, dynamic> json) {
    return CrmTasksSummary(
      total: asInt(json['total']),
      dueToday: asInt(json['today'] ?? json['due_today']),
      upcoming: asInt(json['upcoming']),
      overdue: asInt(json['overdue']),
      completed: asInt(json['completed']),
      thisWeek: asInt(json['this_week']),
      thisMonth: asInt(json['this_month']),
    );
  }
}

class CrmMeetingItem {
  final String id;
  final String title;
  final String? description;
  final String? startsAt;
  final int durationMinutes;
  final String status;
  final String? contactName;
  final String? leadId;

  const CrmMeetingItem({
    required this.id,
    required this.title,
    this.description,
    this.startsAt,
    this.durationMinutes = 30,
    this.status = 'scheduled',
    this.contactName,
    this.leadId,
  });

  factory CrmMeetingItem.fromJson(Map<String, dynamic> json) {
    return CrmMeetingItem(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ??
          json['subject']?.toString() ??
          'Meeting',
      description: json['description']?.toString(),
      startsAt: json['starts_at']?.toString() ??
          json['scheduled_at']?.toString() ??
          json['start_time']?.toString(),
      durationMinutes: asInt(json['duration_minutes'] ?? 30),
      status: json['status']?.toString() ?? 'scheduled',
      contactName: json['contact_name']?.toString(),
      leadId: json['lead_id']?.toString(),
    );
  }
}

class CrmCallItem {
  final String id;
  final String kind;
  final String direction;
  final String status;
  final int? durationSeconds;
  final String? contactName;
  final String? contactPhone;
  final String? userName;
  final String? leadId;
  final String? leadTitle;
  final String? occurredAt;
  final String? outcome;
  final String? notes;

  const CrmCallItem({
    required this.id,
    this.kind = 'whatsapp',
    this.direction = 'outbound',
    this.status = 'completed',
    this.durationSeconds,
    this.contactName,
    this.contactPhone,
    this.userName,
    this.leadId,
    this.leadTitle,
    this.occurredAt,
    this.outcome,
    this.notes,
  });

  factory CrmCallItem.fromJson(Map<String, dynamic> json) {
    return CrmCallItem(
      id: json['id']?.toString() ?? '',
      kind: json['kind']?.toString() ?? 'whatsapp',
      direction: json['direction']?.toString() ?? 'outbound',
      status: json['status']?.toString() ?? 'completed',
      durationSeconds: json['duration_seconds'] == null
          ? null
          : asInt(json['duration_seconds']),
      contactName: json['contact_name']?.toString(),
      contactPhone: json['contact_phone']?.toString(),
      userName: json['user_name']?.toString(),
      leadId: json['lead_id']?.toString(),
      leadTitle: json['lead_title']?.toString(),
      occurredAt: json['occurred_at']?.toString(),
      outcome: json['outcome']?.toString(),
      notes: json['notes']?.toString(),
    );
  }
}
