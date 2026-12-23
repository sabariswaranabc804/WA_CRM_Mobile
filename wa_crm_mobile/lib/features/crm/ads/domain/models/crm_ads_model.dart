import 'package:wa_crm_mobile/core/utils/json_utils.dart';

class CrmAdsAnalytics {
  final int spendPaise;
  final int revenuePaise;
  final int clicks;
  final int newContacts;
  final int leads;
  final int wonLeads;
  final int? cplPaise;
  final int? cpaPaise;
  final double? roas;
  final List<CrmAdCampaign> campaigns;

  const CrmAdsAnalytics({
    this.spendPaise = 0,
    this.revenuePaise = 0,
    this.clicks = 0,
    this.newContacts = 0,
    this.leads = 0,
    this.wonLeads = 0,
    this.cplPaise,
    this.cpaPaise,
    this.roas,
    this.campaigns = const [],
  });

  factory CrmAdsAnalytics.fromJson(Map<String, dynamic> json) {
    final totals = json['totals'] is Map
        ? Map<String, dynamic>.from(json['totals'] as Map)
        : <String, dynamic>{};
    final rawCampaigns = json['campaigns'];
    final campaigns = rawCampaigns is List
        ? rawCampaigns
            .whereType<Map>()
            .map((m) => CrmAdCampaign.fromJson(Map<String, dynamic>.from(m)))
            .toList()
        : const <CrmAdCampaign>[];
    return CrmAdsAnalytics(
      spendPaise: asInt(totals['spend_paise']),
      revenuePaise: asInt(totals['revenue_paise']),
      clicks: asInt(totals['clicks']),
      newContacts: asInt(totals['new_contacts']),
      leads: asInt(totals['leads']),
      wonLeads: asInt(totals['won_leads']),
      cplPaise: totals['cpl_paise'] == null ? null : asInt(totals['cpl_paise']),
      cpaPaise: totals['cpa_paise'] == null ? null : asInt(totals['cpa_paise']),
      roas: totals['roas'] == null ? null : _asDouble(totals['roas']),
      campaigns: campaigns,
    );
  }
}

class CrmAdCampaign {
  final String id;
  final String name;
  final String platform;
  final String status;
  final String? metaCampaignId;
  final List<String> adIds;
  final int spendPaise;
  final int leads;
  final int wonLeads;
  final int clicks;

  const CrmAdCampaign({
    required this.id,
    required this.name,
    this.platform = 'meta',
    this.status = 'active',
    this.metaCampaignId,
    this.adIds = const [],
    this.spendPaise = 0,
    this.leads = 0,
    this.wonLeads = 0,
    this.clicks = 0,
  });

  factory CrmAdCampaign.fromJson(Map<String, dynamic> json) {
    final rawAdIds = json['ad_ids'];
    final adIds = rawAdIds is List
        ? rawAdIds.map((e) => e.toString()).where((s) => s.isNotEmpty).toList()
        : const <String>[];
    return CrmAdCampaign(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Campaign',
      platform: json['platform']?.toString() ?? 'meta',
      status: json['status']?.toString() ?? 'active',
      metaCampaignId: json['meta_campaign_id']?.toString(),
      adIds: adIds,
      spendPaise: asInt(json['spend_paise']),
      leads: asInt(json['leads']),
      wonLeads: asInt(json['won_leads']),
      clicks: asInt(json['clicks']),
    );
  }
}

class CrmAdConversation {
  final String id;
  final String contactName;
  final String? phone;
  final String? adHeadline;
  final String? adId;
  final String? campaignName;
  final String? leadStatus;
  final String? createdAt;

  const CrmAdConversation({
    required this.id,
    required this.contactName,
    this.phone,
    this.adHeadline,
    this.adId,
    this.campaignName,
    this.leadStatus,
    this.createdAt,
  });

  factory CrmAdConversation.fromJson(Map<String, dynamic> json) {
    return CrmAdConversation(
      id: json['id']?.toString() ?? '',
      contactName: json['contact_name']?.toString() ??
          json['name']?.toString() ??
          'Unknown contact',
      phone: json['contact_phone']?.toString() ?? json['phone']?.toString(),
      adHeadline: json['ad_headline']?.toString() ?? json['headline']?.toString(),
      adId: json['ad_id']?.toString(),
      campaignName: json['campaign_name']?.toString(),
      leadStatus: json['lead_status']?.toString(),
      createdAt: json['created_at']?.toString(),
    );
  }
}

double _asDouble(dynamic value) {
  if (value is num) return value.toDouble();
  return double.tryParse(value?.toString() ?? '') ?? 0;
}
