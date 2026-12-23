import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/crm/ads/domain/models/crm_ads_model.dart';

part 'crm_ads_controller_state.freezed.dart';

@freezed
abstract class CrmAdsControllerState with _$CrmAdsControllerState {
  const CrmAdsControllerState._();

  const factory CrmAdsControllerState({
    @Default(30) int days,
    CrmAdsAnalytics? analytics,
    @Default([]) List<CrmAdCampaign> campaigns,
    @Default([]) List<CrmAdConversation> conversations,
    @Default(0) int conversationsTotal,
    @Default('all') String leadStatusFilter,
    @Default('all') String campaignFilter,
    @Default('') String searchQuery,
    @Default(true) bool isLoading,
    @Default(false) bool isMutating,
    String? errorMessage,
  }) = _CrmAdsControllerState;

  factory CrmAdsControllerState.initial() => const CrmAdsControllerState();

  int get activeConvFilterCount {
    var count = 0;
    if (leadStatusFilter != 'all') count++;
    if (campaignFilter != 'all') count++;
    return count;
  }

  bool get hasAnyConvFilter =>
      activeConvFilterCount > 0 || searchQuery.trim().isNotEmpty;
}
