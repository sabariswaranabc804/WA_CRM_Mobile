// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_deals_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CrmDealsController)
final crmDealsControllerProvider = CrmDealsControllerProvider._();

final class CrmDealsControllerProvider
    extends $NotifierProvider<CrmDealsController, CrmDealsControllerState> {
  CrmDealsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmDealsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmDealsControllerHash();

  @$internal
  @override
  CrmDealsController create() => CrmDealsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmDealsControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmDealsControllerState>(value),
    );
  }
}

String _$crmDealsControllerHash() =>
    r'0246eafd3bb55c00c6bcd5f6363796191cd571d3';

abstract class _$CrmDealsController extends $Notifier<CrmDealsControllerState> {
  CrmDealsControllerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<CrmDealsControllerState, CrmDealsControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CrmDealsControllerState, CrmDealsControllerState>,
              CrmDealsControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
