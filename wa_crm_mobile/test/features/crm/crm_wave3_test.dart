import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_model.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';

void main() {
  test('CRM Activity models parse live JSON payloads', () {
    final task = CrmTaskItem.fromJson({
      'id': 1,
      'title': 'Follow up',
      'task_type': 'call',
      'status': 'open',
      'owner_name': 'Social Team',
    });
    expect(task.title, 'Follow up');
    expect(task.taskType, 'call');

    final summary = CrmTasksSummary.fromJson({
      'total': 5,
      'due_today': 2,
      'overdue': 1,
      'completed': 2,
    });
    expect(summary.dueToday, 2);
    expect(summary.overdue, 1);

    final call = CrmCallItem.fromJson({
      'id': 9,
      'direction': 'inbound',
      'status': 'completed',
      'duration_seconds': 45,
      'contact_name': 'Priya',
    });
    expect(call.direction, 'inbound');
    expect(call.durationSeconds, 45);
  });

  test('CRM Document models parse live JSON payloads', () {
    final doc = CrmDocumentItem.fromJson({
      'id': 4,
      'name': 'Agreement.pdf',
      'category': 'agreement',
      'size_bytes': 1024,
      'related_type': 'deal',
    });
    expect(doc.name, 'Agreement.pdf');
    expect(doc.category, 'agreement');

    final stats = CrmDocumentStats.fromJson({
      'total': 3,
      'by_category': {'contract': 1, 'agreement': 2},
    });
    expect(stats.total, 3);
    expect(stats.countFor('agreement'), 2);
  });
}
