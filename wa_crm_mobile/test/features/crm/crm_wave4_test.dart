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
