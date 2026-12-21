import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/domain/models/crm_dashboard_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';

void main() {
  test('CrmFormatters formats paise into INR cleanly', () {
    expect(CrmFormatters.formatPaise(500000), contains('5,000'));
    expect(CrmFormatters.formatPaise(0), contains('0'));
  });

  test('CrmDashboardData.fromJson parses live dashboard payload', () {
    final data = CrmDashboardData.fromJson({
      'pipeline': {'id': 1, 'name': 'Default pipeline'},
      'kpis': {
        'new_deals': 4,
        'open_deals': 2,
        'won_deals': 1,
        'lost_deals': 0,
        'won_revenue_paise': 500000,
        'open_value_paise': 1200000,
        'overdue_deals': 1,
        'conversion_rate': 50,
      },
      'funnel': [
        {'name': 'New lead', 'reached': 4, 'pct_of_first': 100},
      ],
      'owners': [
        {
          'owner_name': 'Social Team',
          'deals': 4,
          'won_count': 1,
          'won_value_paise': 500000,
          'win_rate': 25,
        },
      ],
      'won_lost': {'won': 1, 'lost': 0},
      'today_tasks': {'total': 2},
      'pending_follow_ups': {'total': 3},
    });

    expect(data.pipelineName, 'Default pipeline');
    expect(data.kpis.openDeals, 2);
    expect(data.kpis.wonRevenuePaise, 500000);
    expect(data.funnel.first.name, 'New lead');
    expect(data.owners.first.ownerName, 'Social Team');
    expect(data.todayTasksTotal, 2);
    expect(data.pendingFollowUpsTotal, 3);
  });

  test('CrmLead.fromJson and CrmLeadsStats.fromJson parse live payloads', () {
    final lead = CrmLead.fromJson({
      'id': 1,
      'reference': 'L-1',
      'name': 'Priya',
      'phone': '+919876543210',
      'company': 'Acme',
      'source': 'whatsapp',
      'status': 'converted',
      'score': 82,
      'estimated_value_paise': 250000,
      'owner_name': 'Social Team',
    });
    expect(lead.id, '1');
    expect(lead.reference, 'L-1');
    expect(lead.score, 82);
    expect(lead.estimatedValuePaise, 250000);

    final stats = CrmLeadsStats.fromJson({
      'total': 5,
      'created_this_month': 2,
      'converted_this_month': 1,
      'won': 1,
      'lost': 0,
      'by_status': {'new': 2, 'converted': 1},
    });
    expect(stats.total, 5);
    expect(stats.countFor('new'), 2);
    expect(stats.countFor('converted'), 1);
  });
}
