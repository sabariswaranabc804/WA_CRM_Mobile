// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_setup_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CrmSetupController)
final crmSetupControllerProvider = CrmSetupControllerProvider._();

final class CrmSetupControllerProvider
    extends $NotifierProvider<CrmSetupController, CrmSetupControllerState> {
  CrmSetupControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmSetupControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmSetupControllerHash();

  @$internal
  @override
  CrmSetupController create() => CrmSetupController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmSetupControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmSetupControllerState>(value),
    );
  }
}

String _$crmSetupControllerHash() =>
    r'08d1dc200fb2583b6f63a81af4e7b019d848c5de';

abstract class _$CrmSetupController extends $Notifier<CrmSetupControllerState> {
  CrmSetupControllerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<CrmSetupControllerState, CrmSetupControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CrmSetupControllerState, CrmSetupControllerState>,
              CrmSetupControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
