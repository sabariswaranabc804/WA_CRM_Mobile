// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_dashboard_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(crmDashboardRepository)
final crmDashboardRepositoryProvider = CrmDashboardRepositoryProvider._();

final class CrmDashboardRepositoryProvider
    extends
        $FunctionalProvider<
          CrmDashboardRepository,
          CrmDashboardRepository,
          CrmDashboardRepository
        >
    with $Provider<CrmDashboardRepository> {
  CrmDashboardRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crmDashboardRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crmDashboardRepositoryHash();

  @$internal
  @override
  $ProviderElement<CrmDashboardRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CrmDashboardRepository create(Ref ref) {
    return crmDashboardRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmDashboardRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmDashboardRepository>(value),
    );
  }
}

String _$crmDashboardRepositoryHash() =>
    r'4ab755163c13f2e47960656f101be2b3ae56cc48';
