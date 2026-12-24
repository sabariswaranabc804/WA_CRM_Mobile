import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/features/crm/ads/presentation/screens/crm_ads_screen.dart';
import 'package:wa_crm_mobile/features/crm/reports/presentation/screens/crm_reports_screen.dart';
import 'package:wa_crm_mobile/features/crm/setup/presentation/screens/crm_setup_screen.dart';

void main() {
  test('CrmAdsAnalytics.fromJson parses totals and campaigns', () {
    final a = CrmAdsAnalytics.fromJson({
      'totals': {
        'spend_paise': 150000,
        'leads': 10,
        'won_leads': 2,
        'cpl_paise': 15000,
        'roas': 2.5,
      },
      'campaigns': [
        {'name': 'Diwali CTWA', 'spend_paise': 150000, 'leads': 10},
      ],
    });
    expect(a.spendPaise, 150000);
    expect(a.leads, 10);
    expect(a.roas, 2.5);
    expect(a.campaigns.length, 1);
  });

  test('CrmReportData.fromJson parses KPIs and breakdowns', () {
    final r = CrmReportData.fromJson({
      'kpis': {
        'new_deals': 8,
        'won_deals': 3,
        'lost_deals': 1,
        'won_revenue_paise': 900000,
      },
      'sources': [
        {'label': 'WhatsApp', 'deals': 5, 'won_count': 2},
      ],
      'owners': [
        {'owner_name': 'Social Team', 'deals': 8, 'won_value_paise': 900000},
      ],
    });
    expect(r.newDeals, 8);
    expect(r.wonDeals, 3);
    expect(r.sources.length, 1);
    expect(r.owners.length, 1);
  });

  test('CrmReportData.fromJson parses trend, comparison period and funnel text', () {
    final r = CrmReportData.fromJson({
      'period': {'from': '2026-12-01', 'to': '2026-12-24'},
      'previous_period': {'from': '2026-11-07', 'to': '2026-11-30'},
      'funnel': [
        {'name': 'New lead', 'reached': 2, 'pct_of_first': 100, 'step_conversion': 100},
        {'name': 'Contacted', 'reached': 1, 'pct_of_first': 50, 'step_conversion': 50},
      ],
      'stage_times': [
        {'name': 'New lead', 'moves': 2, 'avg_hours': 0, 'sla_hours': 1},
        {'name': 'Contacted', 'moves': 1, 'avg_hours': 3.5, 'sla_hours': 24},
      ],
      'trend': {
        'granularity': 'day',
        'buckets': [
          {'bucket': '2026-12-01', 'created': 0, 'won': 0, 'won_value_paise': 0},
          {'bucket': '2026-12-18', 'created': 1, 'won': 1, 'won_value_paise': 500000},
        ],
      },
    });
    expect(r.comparisonRangeLabel, '1 Dec – 24 Dec vs 7 Nov – 30 Nov');
    expect(r.funnelStepConversionText, 'Step conversion: Contacted 50%');
    expect(r.stageTimes[0].detailSummary, '— / SLA 1h · 2 moves');
    expect(r.stageTimes[1].detailSummary, '3.5h / SLA 1d · 1 moves');
    expect(r.trend.granularity, 'day');
    expect(r.trend.hasActivity, isTrue);
    expect(r.trend.buckets.length, 2);
    expect(r.trend.buckets[1].shortLabel, '18 Dec');
  });

  test('CrmSettingsData.fromJson parses routing and lookup lists', () {
    final s = CrmSettingsData.fromJson({
      'enquiry_routing': {'chatbot': 'leads', 'ads': 'deals'},
      'lead_sources': ['WhatsApp', {'label': 'Website'}],
      'lost_reasons': ['Price too high'],
      'unqualified_reasons': ['Spam'],
      'document_categories': ['Contract', 'Invoice'],
    });
    expect(s.chatbotRouting, 'leads');
    expect(s.adsRouting, 'deals');
    expect(s.leadSources, ['WhatsApp', 'Website']);
    expect(s.documentCategories, ['Contract', 'Invoice']);
  });
}
