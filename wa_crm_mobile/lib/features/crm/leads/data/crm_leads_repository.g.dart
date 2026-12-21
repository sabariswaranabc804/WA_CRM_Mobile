// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_leads_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(crmLeadsRepository)
final crmLeadsRepositoryProvider = CrmLeadsRepositoryProvider._();

final class CrmLeadsRepositoryProvider
    extends
        $FunctionalProvider<
          CrmLeadsRepository,
          CrmLeadsRepository,
          CrmLeadsRepository
        >
    with $Provider<CrmLeadsRepository> {
  CrmLeadsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmLeadsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmLeadsRepositoryHash();

  @$internal
  @override
  $ProviderElement<CrmLeadsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CrmLeadsRepository create(Ref ref) {
    return crmLeadsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmLeadsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmLeadsRepository>(value),
    );
  }
}

String _$crmLeadsRepositoryHash() =>
    r'204f31cc2a6eb84feb0659214c993c5babe52c19';
