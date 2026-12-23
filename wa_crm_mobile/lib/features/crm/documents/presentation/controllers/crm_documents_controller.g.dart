// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_documents_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CrmDocumentsController)
final crmDocumentsControllerProvider = CrmDocumentsControllerProvider._();

final class CrmDocumentsControllerProvider
    extends
        $NotifierProvider<CrmDocumentsController, CrmDocumentsControllerState> {
  CrmDocumentsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmDocumentsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmDocumentsControllerHash();

  @$internal
  @override
  CrmDocumentsController create() => CrmDocumentsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmDocumentsControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmDocumentsControllerState>(value),
    );
  }
}

String _$crmDocumentsControllerHash() =>
    r'b08a94ff8aeee8ac2a37ade74e6ddd530516c1d4';

abstract class _$CrmDocumentsController
    extends $Notifier<CrmDocumentsControllerState> {
  CrmDocumentsControllerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<CrmDocumentsControllerState, CrmDocumentsControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                CrmDocumentsControllerState,
                CrmDocumentsControllerState
              >,
              CrmDocumentsControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
