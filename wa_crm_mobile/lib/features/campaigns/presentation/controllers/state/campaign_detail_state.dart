import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign.dart';

class CampaignDetailState {
  final Campaign campaign;
  final CampaignStats? stats;
  final List<CampaignRecipient> recipients;
  final String? recipientStatus;
  final String searchQuery;
  final int recipientOffset;
  final bool hasMoreRecipients;
  final bool isLoading;
  final bool isLoadingRecipients;
  final bool isLoadingMoreRecipients;
  final bool isActing;

  const CampaignDetailState({
    required this.campaign,
    this.stats,
    this.recipients = const [],
    this.recipientStatus,
    this.searchQuery = '',
    this.recipientOffset = 0,
    this.hasMoreRecipients = true,
    this.isLoading = true,
    this.isLoadingRecipients = false,
    this.isLoadingMoreRecipients = false,
    this.isActing = false,
  });

  List<CampaignRecipient> get visibleRecipients {
    final q = searchQuery.trim().toLowerCase();
    if (q.isEmpty) return recipients;
    return recipients.where((r) {
      return r.displayName.toLowerCase().contains(q) ||
          r.displayTarget.toLowerCase().contains(q) ||
          (r.errorMessage ?? '').toLowerCase().contains(q) ||
          (r.messageId ?? '').toLowerCase().contains(q);
    }).toList();
  }

  CampaignDetailState copyWith({
    Campaign? campaign,
    CampaignStats? stats,
    List<CampaignRecipient>? recipients,
    String? recipientStatus,
    bool clearRecipientStatus = false,
    String? searchQuery,
    int? recipientOffset,
    bool? hasMoreRecipients,
    bool? isLoading,
    bool? isLoadingRecipients,
    bool? isLoadingMoreRecipients,
    bool? isActing,
  }) {
    return CampaignDetailState(
      campaign: campaign ?? this.campaign,
      stats: stats ?? this.stats,
      recipients: recipients ?? this.recipients,
      recipientStatus: clearRecipientStatus
          ? null
          : (recipientStatus ?? this.recipientStatus),
      searchQuery: searchQuery ?? this.searchQuery,
      recipientOffset: recipientOffset ?? this.recipientOffset,
      hasMoreRecipients: hasMoreRecipients ?? this.hasMoreRecipients,
      isLoading: isLoading ?? this.isLoading,
      isLoadingRecipients: isLoadingRecipients ?? this.isLoadingRecipients,
      isLoadingMoreRecipients:
          isLoadingMoreRecipients ?? this.isLoadingMoreRecipients,
      isActing: isActing ?? this.isActing,
    );
  }
}
