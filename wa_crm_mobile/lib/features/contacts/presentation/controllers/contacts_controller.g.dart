// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contacts_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ContactsController)
final contactsControllerProvider = ContactsControllerProvider._();

final class ContactsControllerProvider
    extends $NotifierProvider<ContactsController, ContactsControllerState> {
  ContactsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'contactsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$contactsControllerHash();

  @$internal
  @override
  ContactsController create() => ContactsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ContactsControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ContactsControllerState>(value),
    );
  }
}

String _$contactsControllerHash() =>
    r'fac881baac44029fd46383ab103047bf64ef6712';

abstract class _$ContactsController extends $Notifier<ContactsControllerState> {
  ContactsControllerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<ContactsControllerState, ContactsControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ContactsControllerState, ContactsControllerState>,
              ContactsControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
