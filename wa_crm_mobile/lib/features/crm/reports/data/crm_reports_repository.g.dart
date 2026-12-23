// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_reports_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(crmReportsRepository)
final crmReportsRepositoryProvider = CrmReportsRepositoryProvider._();

final class CrmReportsRepositoryProvider
    extends
        $FunctionalProvider<
          CrmReportsRepository,
          CrmReportsRepository,
          CrmReportsRepository
        >
    with $Provider<CrmReportsRepository> {
  CrmReportsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmReportsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmReportsRepositoryHash();

  @$internal
  @override
  $ProviderElement<CrmReportsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CrmReportsRepository create(Ref ref) {
    return crmReportsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmReportsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmReportsRepository>(value),
    );
  }
}

String _$crmReportsRepositoryHash() =>
    r'8f01985dd96438a3b1ce620d7db7ab9b2dd08899';
