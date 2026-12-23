// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_ads_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(crmAdsRepository)
final crmAdsRepositoryProvider = CrmAdsRepositoryProvider._();

final class CrmAdsRepositoryProvider
    extends
        $FunctionalProvider<
          CrmAdsRepository,
          CrmAdsRepository,
          CrmAdsRepository
        >
    with $Provider<CrmAdsRepository> {
  CrmAdsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmAdsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmAdsRepositoryHash();

  @$internal
  @override
  $ProviderElement<CrmAdsRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CrmAdsRepository create(Ref ref) {
    return crmAdsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmAdsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmAdsRepository>(value),
    );
  }
}

String _$crmAdsRepositoryHash() => r'194b461cf8e3dff45c3c93901e38b91bbd710cc5';
