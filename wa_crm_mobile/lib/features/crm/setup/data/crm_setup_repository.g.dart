// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_setup_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(crmSetupRepository)
final crmSetupRepositoryProvider = CrmSetupRepositoryProvider._();

final class CrmSetupRepositoryProvider
    extends
        $FunctionalProvider<
          CrmSetupRepository,
          CrmSetupRepository,
          CrmSetupRepository
        >
    with $Provider<CrmSetupRepository> {
  CrmSetupRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmSetupRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmSetupRepositoryHash();

  @$internal
  @override
  $ProviderElement<CrmSetupRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CrmSetupRepository create(Ref ref) {
    return crmSetupRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmSetupRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmSetupRepository>(value),
    );
  }
}

String _$crmSetupRepositoryHash() =>
    r'6826636bc2f655f4e003c52643171263e8994f30';
