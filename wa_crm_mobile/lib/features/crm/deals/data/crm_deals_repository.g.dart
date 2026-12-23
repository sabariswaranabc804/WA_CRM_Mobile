// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_deals_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(crmDealsRepository)
final crmDealsRepositoryProvider = CrmDealsRepositoryProvider._();

final class CrmDealsRepositoryProvider
    extends
        $FunctionalProvider<
          CrmDealsRepository,
          CrmDealsRepository,
          CrmDealsRepository
        >
    with $Provider<CrmDealsRepository> {
  CrmDealsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmDealsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmDealsRepositoryHash();

  @$internal
  @override
  $ProviderElement<CrmDealsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CrmDealsRepository create(Ref ref) {
    return crmDealsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmDealsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmDealsRepository>(value),
    );
  }
}

String _$crmDealsRepositoryHash() =>
    r'358ae2b5cf5f57ac04d0037c6e3ae4ff256f095c';
