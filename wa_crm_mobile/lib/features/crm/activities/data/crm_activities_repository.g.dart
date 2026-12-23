// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_activities_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(crmActivitiesRepository)
final crmActivitiesRepositoryProvider = CrmActivitiesRepositoryProvider._();

final class CrmActivitiesRepositoryProvider
    extends
        $FunctionalProvider<
          CrmActivitiesRepository,
          CrmActivitiesRepository,
          CrmActivitiesRepository
        >
    with $Provider<CrmActivitiesRepository> {
  CrmActivitiesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmActivitiesRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmActivitiesRepositoryHash();

  @$internal
  @override
  $ProviderElement<CrmActivitiesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CrmActivitiesRepository create(Ref ref) {
    return crmActivitiesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmActivitiesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmActivitiesRepository>(value),
    );
  }
}

String _$crmActivitiesRepositoryHash() =>
    r'0c0447d41e5cb73eab7dffde43a679d5fac6b66f';
