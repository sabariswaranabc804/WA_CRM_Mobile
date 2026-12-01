import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign.dart';

part 'campaigns_controller_state.freezed.dart';

@freezed
abstract class CampaignsControllerState with _$CampaignsControllerState {
  const CampaignsControllerState._();

  const factory CampaignsControllerState({
    @Default([]) List<Campaign> campaigns,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    String? errorMessage,
    @Default('all') String selectedStatus,
    @Default('') String searchQuery,
    @Default(0) int offset,
    @Default(true) bool hasMore,
  }) = _CampaignsControllerState;

  List<Campaign> get filteredCampaigns {
    final q = searchQuery.trim().toLowerCase();
    if (q.isEmpty) return campaigns;
    return campaigns
        .where(
          (c) =>
              c.name.toLowerCase().contains(q) ||
              c.status.toLowerCase().contains(q) ||
              c.channel.toLowerCase().contains(q),
        )
        .toList();
  }
}
