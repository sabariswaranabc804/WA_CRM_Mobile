/// Typed request model for `POST /api/v1/ads/campaigns`.
class CreateAdCampaignParams {
  final String name;
  final String platform;
  final String status;
  final String? metaCampaignId;
  final List<String> adIds;

  const CreateAdCampaignParams({
    required this.name,
    this.platform = 'meta',
    this.status = 'active',
    this.metaCampaignId,
    this.adIds = const [],
  });

  Map<String, dynamic> toJson() => {
        'name': name.trim(),
        'platform': platform,
        'status': status,
        if (metaCampaignId != null && metaCampaignId!.trim().isNotEmpty)
          'meta_campaign_id': metaCampaignId!.trim(),
        if (adIds.isNotEmpty) 'ad_ids': adIds,
      };
}
