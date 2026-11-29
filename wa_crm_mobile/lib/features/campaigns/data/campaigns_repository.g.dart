// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaigns_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(campaignsRepository)
final campaignsRepositoryProvider = CampaignsRepositoryProvider._();

final class CampaignsRepositoryProvider
    extends
        $FunctionalProvider<
          CampaignsRepository,
          CampaignsRepository,
          CampaignsRepository
        >
    with $Provider<CampaignsRepository> {
  CampaignsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'campaignsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$campaignsRepositoryHash();

  @$internal
  @override
  $ProviderElement<CampaignsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CampaignsRepository create(Ref ref) {
    return campaignsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CampaignsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CampaignsRepository>(value),
    );
  }
}

String _$campaignsRepositoryHash() =>
    r'c2b54be0d39b478b2b732be138816132ca7b888b';
