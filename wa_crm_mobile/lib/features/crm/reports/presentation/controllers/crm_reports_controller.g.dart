// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_reports_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CrmReportsController)
final crmReportsControllerProvider = CrmReportsControllerProvider._();

final class CrmReportsControllerProvider
    extends $NotifierProvider<CrmReportsController, CrmReportsControllerState> {
  CrmReportsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmReportsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmReportsControllerHash();

  @$internal
  @override
  CrmReportsController create() => CrmReportsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmReportsControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmReportsControllerState>(value),
    );
  }
}

String _$crmReportsControllerHash() =>
    r'cae09cce5f7ca4d821f5d9d55b525de283999977';

abstract class _$CrmReportsController
    extends $Notifier<CrmReportsControllerState> {
  CrmReportsControllerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<CrmReportsControllerState, CrmReportsControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CrmReportsControllerState, CrmReportsControllerState>,
              CrmReportsControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
