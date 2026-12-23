// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_ads_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CrmAdsController)
final crmAdsControllerProvider = CrmAdsControllerProvider._();

final class CrmAdsControllerProvider
    extends $NotifierProvider<CrmAdsController, CrmAdsControllerState> {
  CrmAdsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmAdsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmAdsControllerHash();

  @$internal
  @override
  CrmAdsController create() => CrmAdsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmAdsControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmAdsControllerState>(value),
    );
  }
}

String _$crmAdsControllerHash() => r'2ffb23214d5cc3981e42283be76411cdf6813b52';

abstract class _$CrmAdsController extends $Notifier<CrmAdsControllerState> {
  CrmAdsControllerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CrmAdsControllerState, CrmAdsControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CrmAdsControllerState, CrmAdsControllerState>,
              CrmAdsControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
