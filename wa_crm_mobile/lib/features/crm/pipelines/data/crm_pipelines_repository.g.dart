// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_pipelines_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(crmPipelinesRepository)
final crmPipelinesRepositoryProvider = CrmPipelinesRepositoryProvider._();

final class CrmPipelinesRepositoryProvider
    extends
        $FunctionalProvider<
          CrmPipelinesRepository,
          CrmPipelinesRepository,
          CrmPipelinesRepository
        >
    with $Provider<CrmPipelinesRepository> {
  CrmPipelinesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmPipelinesRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmPipelinesRepositoryHash();

  @$internal
  @override
  $ProviderElement<CrmPipelinesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CrmPipelinesRepository create(Ref ref) {
    return crmPipelinesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmPipelinesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmPipelinesRepository>(value),
    );
  }
}

String _$crmPipelinesRepositoryHash() =>
    r'901b64af421fabaf818500eee182eed638034c26';
