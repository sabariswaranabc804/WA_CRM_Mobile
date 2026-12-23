// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_dashboard_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CrmDashboardController)
final crmDashboardControllerProvider = CrmDashboardControllerProvider._();

final class CrmDashboardControllerProvider
    extends
        $NotifierProvider<CrmDashboardController, CrmDashboardControllerState> {
  CrmDashboardControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmDashboardControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmDashboardControllerHash();

  @$internal
  @override
  CrmDashboardController create() => CrmDashboardController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmDashboardControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmDashboardControllerState>(value),
    );
  }
}

String _$crmDashboardControllerHash() =>
    r'4013336df19e19c15b3125c822fda9037e63fac2';

abstract class _$CrmDashboardController
    extends $Notifier<CrmDashboardControllerState> {
  CrmDashboardControllerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<CrmDashboardControllerState, CrmDashboardControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                CrmDashboardControllerState,
                CrmDashboardControllerState
              >,
              CrmDashboardControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
