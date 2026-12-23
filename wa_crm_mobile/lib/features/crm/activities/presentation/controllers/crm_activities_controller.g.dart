// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_activities_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CrmActivitiesController)
final crmActivitiesControllerProvider = CrmActivitiesControllerProvider._();

final class CrmActivitiesControllerProvider
    extends
        $NotifierProvider<
          CrmActivitiesController,
          CrmActivitiesControllerState
        > {
  CrmActivitiesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmActivitiesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmActivitiesControllerHash();

  @$internal
  @override
  CrmActivitiesController create() => CrmActivitiesController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmActivitiesControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmActivitiesControllerState>(value),
    );
  }
}

String _$crmActivitiesControllerHash() =>
    r'7055a0fa1bca303112f5880a47df3decacfcac6d';

abstract class _$CrmActivitiesController
    extends $Notifier<CrmActivitiesControllerState> {
  CrmActivitiesControllerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<CrmActivitiesControllerState, CrmActivitiesControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                CrmActivitiesControllerState,
                CrmActivitiesControllerState
              >,
              CrmActivitiesControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
