// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_deal_detail_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CrmDealDetailController)
final crmDealDetailControllerProvider = CrmDealDetailControllerFamily._();

final class CrmDealDetailControllerProvider
    extends
        $NotifierProvider<
          CrmDealDetailController,
          CrmDealDetailControllerState
        > {
  CrmDealDetailControllerProvider._({
    required CrmDealDetailControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'crmDealDetailControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$crmDealDetailControllerHash();

  @override
  String toString() {
    return r'crmDealDetailControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CrmDealDetailController create() => CrmDealDetailController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrmDealDetailControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrmDealDetailControllerState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CrmDealDetailControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$crmDealDetailControllerHash() =>
    r'f2e0432f8bb927964210b88c9cabe11da609386e';

final class CrmDealDetailControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CrmDealDetailController,
          CrmDealDetailControllerState,
          CrmDealDetailControllerState,
          CrmDealDetailControllerState,
          String
        > {
  CrmDealDetailControllerFamily._()
    : super(
        retry: null,
        name: r'crmDealDetailControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CrmDealDetailControllerProvider call(String dealId) =>
      CrmDealDetailControllerProvider._(argument: dealId, from: this);

  @override
  String toString() => r'crmDealDetailControllerProvider';
}

abstract class _$CrmDealDetailController
    extends $Notifier<CrmDealDetailControllerState> {
  late final _$args = ref.$arg as String;
  String get dealId => _$args;

  CrmDealDetailControllerState build(String dealId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<CrmDealDetailControllerState, CrmDealDetailControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                CrmDealDetailControllerState,
                CrmDealDetailControllerState
              >,
              CrmDealDetailControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
