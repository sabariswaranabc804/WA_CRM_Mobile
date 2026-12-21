import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';

void main() {
  test('CrmPipeline and CrmBoardColumn parse live payloads', () {
    final pipeline = CrmPipeline.fromJson({
      'id': 10009,
      'name': 'finance',
      'is_default': true,
      'lead_count': 1,
      'stages': [
        {
          'id': 1,
          'name': 'New lead',
          'stage_type': 'open',
          'probability': 10,
          'sla_hours': 24,
        },
      ],
    });
    expect(pipeline.id, '10009');
    expect(pipeline.isDefault, isTrue);
    expect(pipeline.stages.first.probability, 10);

    final col = CrmBoardColumn.fromJson({
      'stage': {'id': 1, 'name': 'New lead'},
      'count': 1,
      'value_paise': 500000,
      'leads': [
        {
          'id': 2,
          'title': 'Home Loan',
          'contact_name': 'Ravi',
          'status': 'open',
          'value_paise': 500000,
          'attributes': {'product': 'Home loan'},
        },
      ],
    });
    expect(col.count, 1);
    expect(col.deals.first.displayTitle, 'Home Loan');
    expect(col.deals.first.attributes['product'], 'Home loan');
  });

  test('CrmDealStats, CrmDealActivity, and CrmDealTask parse cleanly', () {
    final stats = CrmDealStats.fromJson({
      'open_count': 3,
      'won_count_this_month': 1,
      'open_value_paise': 900000,
      'overdue_count': 1,
      'conversion_rate': 25,
    });
    expect(stats.openCount, 3);
    expect(stats.wonThisMonth, 1);

    final activity = CrmDealActivity.fromJson({
      'id': 11,
      'type': 'note',
      'body': 'Called customer',
      'user_name': 'Social Team',
    });
    expect(activity.body, 'Called customer');

    final task = CrmDealTask.fromJson({
      'id': 22,
      'title': 'Send quote',
      'status': 'open',
    });
    expect(task.title, 'Send quote');
  });
}
