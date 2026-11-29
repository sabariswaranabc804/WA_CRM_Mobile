// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaigns_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CampaignsController)
final campaignsControllerProvider = CampaignsControllerProvider._();

final class CampaignsControllerProvider
    extends $NotifierProvider<CampaignsController, CampaignsControllerState> {
  CampaignsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'campaignsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$campaignsControllerHash();

  @$internal
  @override
  CampaignsController create() => CampaignsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CampaignsControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CampaignsControllerState>(value),
    );
  }
}

String _$campaignsControllerHash() =>
    r'0355e64c3f73ef8ba487011b00220d80d64c2def';

abstract class _$CampaignsController
    extends $Notifier<CampaignsControllerState> {
  CampaignsControllerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<CampaignsControllerState, CampaignsControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CampaignsControllerState, CampaignsControllerState>,
              CampaignsControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
