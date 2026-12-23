// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_documents_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(crmDocumentsRepository)
final crmDocumentsRepositoryProvider = CrmDocumentsRepositoryProvider._();

final class CrmDocumentsRepositoryProvider
    extends
        $FunctionalProvider<
          CrmDocumentsRepository,
          CrmDocumentsRepository,
          CrmDocumentsRepository
        >
    with $Provider<CrmDocumentsRepository> {
  CrmDocumentsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmDocumentsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmDocumentsRepositoryHash();

  @$internal
  @override
  $ProviderElement<CrmDocumentsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CrmDocumentsRepository create(Ref ref) {
    return crmDocumentsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmDocumentsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmDocumentsRepository>(value),
    );
  }
}

String _$crmDocumentsRepositoryHash() =>
    r'e050b07a084f4f1b9790ae367059fc1050078c57';
