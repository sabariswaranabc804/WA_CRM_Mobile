import 'package:wa_crm_mobile/core/utils/json_utils.dart';

class CrmTaskItem {
  final String id;
  final String title;
  final String? taskType;
  final String status;
  final String? dueAt;
  final String? ownerName;
  final String? leadTitle;

  const CrmTaskItem({
    required this.id,
    required this.title,
    this.taskType,
    this.status = 'open',
    this.dueAt,
    this.ownerName,
    this.leadTitle,
  });

  factory CrmTaskItem.fromJson(Map<String, dynamic> json) {
    return CrmTaskItem(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? json['notes']?.toString() ?? 'Task',
      taskType: json['task_type']?.toString() ?? json['type']?.toString(),
      status: json['status']?.toString() ?? 'open',
      dueAt: json['due_at']?.toString(),
      ownerName: json['owner_name']?.toString() ?? json['user_name']?.toString(),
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

  const CrmTasksSummary({
    this.total = 0,
    this.dueToday = 0,
    this.upcoming = 0,
    this.overdue = 0,
    this.completed = 0,
  });

  factory CrmTasksSummary.fromJson(Map<String, dynamic> json) {
    return CrmTasksSummary(
      total: asInt(json['total']),
      dueToday: asInt(json['due_today'] ?? json['today']),
      upcoming: asInt(json['upcoming']),
      overdue: asInt(json['overdue']),
      completed: asInt(json['completed']),
    );
  }
}

class CrmMeetingItem {
  final String id;
  final String title;
  final String? startsAt;
  final String status;
  final String? contactName;

  const CrmMeetingItem({
    required this.id,
    required this.title,
    this.startsAt,
    this.status = 'scheduled',
    this.contactName,
  });

  factory CrmMeetingItem.fromJson(Map<String, dynamic> json) {
    return CrmMeetingItem(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ??
          json['subject']?.toString() ??
          'Meeting',
      startsAt: json['starts_at']?.toString() ??
          json['scheduled_at']?.toString() ??
          json['start_time']?.toString(),
      status: json['status']?.toString() ?? 'scheduled',
      contactName: json['contact_name']?.toString(),
    );
  }
}

class CrmCallItem {
  final String id;
  final String kind;
  final String direction;
  final String status;
  final int durationSeconds;
  final String? contactName;
  final String? contactPhone;
  final String? userName;
  final String? leadTitle;
  final String? occurredAt;
  final String? outcome;

  const CrmCallItem({
    required this.id,
    this.kind = 'call',
    this.direction = 'outbound',
    this.status = 'completed',
    this.durationSeconds = 0,
    this.contactName,
    this.contactPhone,
    this.userName,
    this.leadTitle,
    this.occurredAt,
    this.outcome,
  });

  factory CrmCallItem.fromJson(Map<String, dynamic> json) {
    return CrmCallItem(
      id: json['id']?.toString() ?? '',
      kind: json['kind']?.toString() ?? 'call',
      direction: json['direction']?.toString() ?? 'outbound',
      status: json['status']?.toString() ?? 'completed',
      durationSeconds: asInt(json['duration_seconds']),
      contactName: json['contact_name']?.toString(),
      contactPhone: json['contact_phone']?.toString(),
      userName: json['user_name']?.toString(),
      leadTitle: json['lead_title']?.toString(),
      occurredAt: json['occurred_at']?.toString(),
      outcome: json['outcome']?.toString(),
    );
  }
}
