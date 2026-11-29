// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contacts_controller_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ContactsControllerState {

 List<Contact> get contacts; List<ContactTag> get tags; int? get selectedTagId; bool get isLoading; bool get isLoadingMore; String? get errorMessage; String get searchQuery; int get currentPage; int get totalPages; int get totalCount;
/// Create a copy of ContactsControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactsControllerStateCopyWith<ContactsControllerState> get copyWith => _$ContactsControllerStateCopyWithImpl<ContactsControllerState>(this as ContactsControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ContactsControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactsControllerState&&const DeepCollectionEquality().equals(other.contacts, _this.contacts)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.selectedTagId, _this.selectedTagId) || other.selectedTagId == _this.selectedTagId)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.totalPages, _this.totalPages) || other.totalPages == _this.totalPages)&&(identical(other.totalCount, _this.totalCount) || other.totalCount == _this.totalCount));
}


@override
int get hashCode {
  final _this = this as ContactsControllerState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.contacts),const DeepCollectionEquality().hash(_this.tags),_this.selectedTagId,_this.isLoading,_this.isLoadingMore,_this.errorMessage,_this.searchQuery,_this.currentPage,_this.totalPages,_this.totalCount);
}

@override
String toString() {
  final _this = this as ContactsControllerState;
  return 'ContactsControllerState(contacts: ${_this.contacts}, tags: ${_this.tags}, selectedTagId: ${_this.selectedTagId}, isLoading: ${_this.isLoading}, isLoadingMore: ${_this.isLoadingMore}, errorMessage: ${_this.errorMessage}, searchQuery: ${_this.searchQuery}, currentPage: ${_this.currentPage}, totalPages: ${_this.totalPages}, totalCount: ${_this.totalCount})';
}


}

/// @nodoc
abstract mixin class $ContactsControllerStateCopyWith<$Res>  {
  factory $ContactsControllerStateCopyWith(ContactsControllerState value, $Res Function(ContactsControllerState) _then) = _$ContactsControllerStateCopyWithImpl;
@useResult
$Res call({
 List<Contact> contacts, List<ContactTag> tags, int? selectedTagId, bool isLoading, bool isLoadingMore, String? errorMessage, String searchQuery, int currentPage, int totalPages, int totalCount
});




}
/// @nodoc
class _$ContactsControllerStateCopyWithImpl<$Res>
    implements $ContactsControllerStateCopyWith<$Res> {
  _$ContactsControllerStateCopyWithImpl(this._self, this._then);

  final ContactsControllerState _self;
  final $Res Function(ContactsControllerState) _then;

/// Create a copy of ContactsControllerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contacts = null,Object? tags = null,Object? selectedTagId = freezed,Object? isLoading = null,Object? isLoadingMore = null,Object? errorMessage = freezed,Object? searchQuery = null,Object? currentPage = null,Object? totalPages = null,Object? totalCount = null,}) {
  return _then(ContactsControllerState(
contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<Contact>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<ContactTag>,selectedTagId: freezed == selectedTagId ? _self.selectedTagId : selectedTagId // ignore: cast_nullable_to_non_nullable
as int?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactsControllerState].
extension ContactsControllerStatePatterns on ContactsControllerState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactsControllerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactsControllerState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactsControllerState value)  $default,){
final _that = this;
switch (_that) {
case _ContactsControllerState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactsControllerState value)?  $default,){
final _that = this;
switch (_that) {
case _ContactsControllerState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Contact> contacts,  List<ContactTag> tags,  int? selectedTagId,  bool isLoading,  bool isLoadingMore,  String? errorMessage,  String searchQuery,  int currentPage,  int totalPages,  int totalCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactsControllerState() when $default != null:
return $default(_that.contacts,_that.tags,_that.selectedTagId,_that.isLoading,_that.isLoadingMore,_that.errorMessage,_that.searchQuery,_that.currentPage,_that.totalPages,_that.totalCount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Contact> contacts,  List<ContactTag> tags,  int? selectedTagId,  bool isLoading,  bool isLoadingMore,  String? errorMessage,  String searchQuery,  int currentPage,  int totalPages,  int totalCount)  $default,) {final _that = this;
switch (_that) {
case _ContactsControllerState():
return $default(_that.contacts,_that.tags,_that.selectedTagId,_that.isLoading,_that.isLoadingMore,_that.errorMessage,_that.searchQuery,_that.currentPage,_that.totalPages,_that.totalCount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Contact> contacts,  List<ContactTag> tags,  int? selectedTagId,  bool isLoading,  bool isLoadingMore,  String? errorMessage,  String searchQuery,  int currentPage,  int totalPages,  int totalCount)?  $default,) {final _that = this;
switch (_that) {
case _ContactsControllerState() when $default != null:
return $default(_that.contacts,_that.tags,_that.selectedTagId,_that.isLoading,_that.isLoadingMore,_that.errorMessage,_that.searchQuery,_that.currentPage,_that.totalPages,_that.totalCount);case _:
  return null;

}
}

}

/// @nodoc


class _ContactsControllerState implements ContactsControllerState {
  const _ContactsControllerState({ List<Contact> contacts = const [],  List<ContactTag> tags = const [], this.selectedTagId, this.isLoading = true, this.isLoadingMore = false, this.errorMessage, this.searchQuery = '', this.currentPage = 1, this.totalPages = 1, this.totalCount = 0}): _contacts = contacts,_tags = tags;
  

 final  List<Contact> _contacts;
@override@JsonKey() List<Contact> get contacts {
  if (_contacts is EqualUnmodifiableListView) return _contacts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contacts);
}

 final  List<ContactTag> _tags;
@override@JsonKey() List<ContactTag> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  int? selectedTagId;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingMore;
@override final  String? errorMessage;
@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  int currentPage;
@override@JsonKey() final  int totalPages;
@override@JsonKey() final  int totalCount;

/// Create a copy of ContactsControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactsControllerStateCopyWith<_ContactsControllerState> get copyWith => __$ContactsControllerStateCopyWithImpl<_ContactsControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactsControllerState&&const DeepCollectionEquality().equals(other.contacts, _contacts)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.selectedTagId, selectedTagId) || other.selectedTagId == selectedTagId)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_contacts),const DeepCollectionEquality().hash(_tags),selectedTagId,isLoading,isLoadingMore,errorMessage,searchQuery,currentPage,totalPages,totalCount);
}

@override
String toString() {
    return 'ContactsControllerState(contacts: $contacts, tags: $tags, selectedTagId: $selectedTagId, isLoading: $isLoading, isLoadingMore: $isLoadingMore, errorMessage: $errorMessage, searchQuery: $searchQuery, currentPage: $currentPage, totalPages: $totalPages, totalCount: $totalCount)';
}


}

/// @nodoc
abstract mixin class _$ContactsControllerStateCopyWith<$Res> implements $ContactsControllerStateCopyWith<$Res> {
  factory _$ContactsControllerStateCopyWith(_ContactsControllerState value, $Res Function(_ContactsControllerState) _then) = __$ContactsControllerStateCopyWithImpl;
@override @useResult
$Res call({
 List<Contact> contacts, List<ContactTag> tags, int? selectedTagId, bool isLoading, bool isLoadingMore, String? errorMessage, String searchQuery, int currentPage, int totalPages, int totalCount
});




}
/// @nodoc
class __$ContactsControllerStateCopyWithImpl<$Res>
    implements _$ContactsControllerStateCopyWith<$Res> {
  __$ContactsControllerStateCopyWithImpl(this._self, this._then);

  final _ContactsControllerState _self;
  final $Res Function(_ContactsControllerState) _then;

/// Create a copy of ContactsControllerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contacts = null,Object? tags = null,Object? selectedTagId = freezed,Object? isLoading = null,Object? isLoadingMore = null,Object? errorMessage = freezed,Object? searchQuery = null,Object? currentPage = null,Object? totalPages = null,Object? totalCount = null,}) {
  return _then(_ContactsControllerState(
contacts: null == contacts ? _self._contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<Contact>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<ContactTag>,selectedTagId: freezed == selectedTagId ? _self.selectedTagId : selectedTagId // ignore: cast_nullable_to_non_nullable
as int?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
