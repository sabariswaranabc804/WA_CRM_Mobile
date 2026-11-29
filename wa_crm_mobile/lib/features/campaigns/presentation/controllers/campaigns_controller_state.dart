import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign.dart';

part 'campaigns_controller_state.freezed.dart';

@freezed
abstract class CampaignsControllerState with _$CampaignsControllerState {
  const factory CampaignsControllerState({
    @Default([]) List<Campaign> campaigns,
    @Default(true) bool isLoading,
    @Default(false) bool isLoadingMore,
    String? errorMessage,
    @Default('all') String selectedStatus,
    @Default(1) int currentPage,
    @Default(1) int totalPages,
    @Default(0) int totalCount,
  }) = _CampaignsControllerState;

  factory CampaignsControllerState.initial() => const CampaignsControllerState();
}
