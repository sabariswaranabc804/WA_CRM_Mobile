// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_pipelines_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CrmPipelinesController)
final crmPipelinesControllerProvider = CrmPipelinesControllerProvider._();

final class CrmPipelinesControllerProvider
    extends
        $NotifierProvider<CrmPipelinesController, CrmPipelinesControllerState> {
  CrmPipelinesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmPipelinesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmPipelinesControllerHash();

  @$internal
  @override
  CrmPipelinesController create() => CrmPipelinesController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmPipelinesControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmPipelinesControllerState>(value),
    );
  }
}

String _$crmPipelinesControllerHash() =>
    r'650961a87fef74c650376611cbe8d2a06c6f2a44';

abstract class _$CrmPipelinesController
    extends $Notifier<CrmPipelinesControllerState> {
  CrmPipelinesControllerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<CrmPipelinesControllerState, CrmPipelinesControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                CrmPipelinesControllerState,
                CrmPipelinesControllerState
              >,
              CrmPipelinesControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
