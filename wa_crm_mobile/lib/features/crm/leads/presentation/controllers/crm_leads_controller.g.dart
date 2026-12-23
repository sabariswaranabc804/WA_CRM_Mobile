// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_leads_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CrmLeadsController)
final crmLeadsControllerProvider = CrmLeadsControllerProvider._();

final class CrmLeadsControllerProvider
    extends $NotifierProvider<CrmLeadsController, CrmLeadsControllerState> {
  CrmLeadsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmLeadsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmLeadsControllerHash();

  @$internal
  @override
  CrmLeadsController create() => CrmLeadsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmLeadsControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmLeadsControllerState>(value),
    );
  }
}

String _$crmLeadsControllerHash() =>
    r'57b4180ddf79db024ce8c145efcbb056e2ba947c';

abstract class _$CrmLeadsController extends $Notifier<CrmLeadsControllerState> {
  CrmLeadsControllerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<CrmLeadsControllerState, CrmLeadsControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CrmLeadsControllerState, CrmLeadsControllerState>,
              CrmLeadsControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
