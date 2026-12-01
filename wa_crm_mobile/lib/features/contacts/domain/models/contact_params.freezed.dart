// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListContactsParams {

 String? get search; String? get tag; int get limit; int get offset;
/// Create a copy of ListContactsParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListContactsParamsCopyWith<ListContactsParams> get copyWith => _$ListContactsParamsCopyWithImpl<ListContactsParams>(this as ListContactsParams, _$identity);

  /// Serializes this ListContactsParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListContactsParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListContactsParams&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.tag, _this.tag) || other.tag == _this.tag)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.offset, _this.offset) || other.offset == _this.offset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListContactsParams;
  return Object.hash(runtimeType,_this.search,_this.tag,_this.limit,_this.offset);
}

@override
String toString() {
  final _this = this as ListContactsParams;
  return 'ListContactsParams(search: ${_this.search}, tag: ${_this.tag}, limit: ${_this.limit}, offset: ${_this.offset})';
}


}

/// @nodoc
abstract mixin class $ListContactsParamsCopyWith<$Res>  {
  factory $ListContactsParamsCopyWith(ListContactsParams value, $Res Function(ListContactsParams) _then) = _$ListContactsParamsCopyWithImpl;
@useResult
$Res call({
 String? search, String? tag, int limit, int offset
});




}
/// @nodoc
class _$ListContactsParamsCopyWithImpl<$Res>
    implements $ListContactsParamsCopyWith<$Res> {
  _$ListContactsParamsCopyWithImpl(this._self, this._then);

  final ListContactsParams _self;
  final $Res Function(ListContactsParams) _then;

/// Create a copy of ListContactsParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = freezed,Object? tag = freezed,Object? limit = null,Object? offset = null,}) {
  return _then(ListContactsParams(
search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ListContactsParams].
extension ListContactsParamsPatterns on ListContactsParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListContactsParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListContactsParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListContactsParams value)  $default,){
final _that = this;
switch (_that) {
case _ListContactsParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListContactsParams value)?  $default,){
final _that = this;
switch (_that) {
case _ListContactsParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? search,  String? tag,  int limit,  int offset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListContactsParams() when $default != null:
return $default(_that.search,_that.tag,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? search,  String? tag,  int limit,  int offset)  $default,) {final _that = this;
switch (_that) {
case _ListContactsParams():
return $default(_that.search,_that.tag,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? search,  String? tag,  int limit,  int offset)?  $default,) {final _that = this;
switch (_that) {
case _ListContactsParams() when $default != null:
return $default(_that.search,_that.tag,_that.limit,_that.offset);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListContactsParams implements ListContactsParams {
  const _ListContactsParams({this.search, this.tag, this.limit = 15, this.offset = 0});
  factory _ListContactsParams.fromJson(Map<String, dynamic> json) => _$ListContactsParamsFromJson(json);

@override final  String? search;
@override final  String? tag;
@override@JsonKey() final  int limit;
@override@JsonKey() final  int offset;

/// Create a copy of ListContactsParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListContactsParamsCopyWith<_ListContactsParams> get copyWith => __$ListContactsParamsCopyWithImpl<_ListContactsParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListContactsParamsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListContactsParams&&(identical(other.search, search) || other.search == search)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.offset, offset) || other.offset == offset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,search,tag,limit,offset);
}

@override
String toString() {
    return 'ListContactsParams(search: $search, tag: $tag, limit: $limit, offset: $offset)';
}


}

/// @nodoc
abstract mixin class _$ListContactsParamsCopyWith<$Res> implements $ListContactsParamsCopyWith<$Res> {
  factory _$ListContactsParamsCopyWith(_ListContactsParams value, $Res Function(_ListContactsParams) _then) = __$ListContactsParamsCopyWithImpl;
@override @useResult
$Res call({
 String? search, String? tag, int limit, int offset
});




}
/// @nodoc
class __$ListContactsParamsCopyWithImpl<$Res>
    implements _$ListContactsParamsCopyWith<$Res> {
  __$ListContactsParamsCopyWithImpl(this._self, this._then);

  final _ListContactsParams _self;
  final $Res Function(_ListContactsParams) _then;

/// Create a copy of ListContactsParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = freezed,Object? tag = freezed,Object? limit = null,Object? offset = null,}) {
  return _then(_ListContactsParams(
search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String?,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CreateContactParams {

@JsonKey(name: 'full_name') String get fullName; String? get phone; String? get email;@JsonKey(name: 'instagram_handle') String? get instagramHandle; List<String> get tags;
/// Create a copy of CreateContactParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateContactParamsCopyWith<CreateContactParams> get copyWith => _$CreateContactParamsCopyWithImpl<CreateContactParams>(this as CreateContactParams, _$identity);

  /// Serializes this CreateContactParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateContactParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateContactParams&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.instagramHandle, _this.instagramHandle) || other.instagramHandle == _this.instagramHandle)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateContactParams;
  return Object.hash(runtimeType,_this.fullName,_this.phone,_this.email,_this.instagramHandle,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as CreateContactParams;
  return 'CreateContactParams(fullName: ${_this.fullName}, phone: ${_this.phone}, email: ${_this.email}, instagramHandle: ${_this.instagramHandle}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $CreateContactParamsCopyWith<$Res>  {
  factory $CreateContactParamsCopyWith(CreateContactParams value, $Res Function(CreateContactParams) _then) = _$CreateContactParamsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'full_name') String fullName, String? phone, String? email,@JsonKey(name: 'instagram_handle') String? instagramHandle, List<String> tags
});




}
/// @nodoc
class _$CreateContactParamsCopyWithImpl<$Res>
    implements $CreateContactParamsCopyWith<$Res> {
  _$CreateContactParamsCopyWithImpl(this._self, this._then);

  final CreateContactParams _self;
  final $Res Function(CreateContactParams) _then;

/// Create a copy of CreateContactParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fullName = null,Object? phone = freezed,Object? email = freezed,Object? instagramHandle = freezed,Object? tags = null,}) {
  return _then(CreateContactParams(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,instagramHandle: freezed == instagramHandle ? _self.instagramHandle : instagramHandle // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateContactParams].
extension CreateContactParamsPatterns on CreateContactParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateContactParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateContactParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateContactParams value)  $default,){
final _that = this;
switch (_that) {
case _CreateContactParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateContactParams value)?  $default,){
final _that = this;
switch (_that) {
case _CreateContactParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'full_name')  String fullName,  String? phone,  String? email, @JsonKey(name: 'instagram_handle')  String? instagramHandle,  List<String> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateContactParams() when $default != null:
return $default(_that.fullName,_that.phone,_that.email,_that.instagramHandle,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'full_name')  String fullName,  String? phone,  String? email, @JsonKey(name: 'instagram_handle')  String? instagramHandle,  List<String> tags)  $default,) {final _that = this;
switch (_that) {
case _CreateContactParams():
return $default(_that.fullName,_that.phone,_that.email,_that.instagramHandle,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'full_name')  String fullName,  String? phone,  String? email, @JsonKey(name: 'instagram_handle')  String? instagramHandle,  List<String> tags)?  $default,) {final _that = this;
switch (_that) {
case _CreateContactParams() when $default != null:
return $default(_that.fullName,_that.phone,_that.email,_that.instagramHandle,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateContactParams extends CreateContactParams {
  const _CreateContactParams({@JsonKey(name: 'full_name') required this.fullName, this.phone, this.email, @JsonKey(name: 'instagram_handle') this.instagramHandle,  List<String> tags = const []}): _tags = tags,super._();
  factory _CreateContactParams.fromJson(Map<String, dynamic> json) => _$CreateContactParamsFromJson(json);

@override@JsonKey(name: 'full_name') final  String fullName;
@override final  String? phone;
@override final  String? email;
@override@JsonKey(name: 'instagram_handle') final  String? instagramHandle;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of CreateContactParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateContactParamsCopyWith<_CreateContactParams> get copyWith => __$CreateContactParamsCopyWithImpl<_CreateContactParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateContactParamsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateContactParams&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.instagramHandle, instagramHandle) || other.instagramHandle == instagramHandle)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fullName,phone,email,instagramHandle,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'CreateContactParams(fullName: $fullName, phone: $phone, email: $email, instagramHandle: $instagramHandle, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$CreateContactParamsCopyWith<$Res> implements $CreateContactParamsCopyWith<$Res> {
  factory _$CreateContactParamsCopyWith(_CreateContactParams value, $Res Function(_CreateContactParams) _then) = __$CreateContactParamsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'full_name') String fullName, String? phone, String? email,@JsonKey(name: 'instagram_handle') String? instagramHandle, List<String> tags
});




}
/// @nodoc
class __$CreateContactParamsCopyWithImpl<$Res>
    implements _$CreateContactParamsCopyWith<$Res> {
  __$CreateContactParamsCopyWithImpl(this._self, this._then);

  final _CreateContactParams _self;
  final $Res Function(_CreateContactParams) _then;

/// Create a copy of CreateContactParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fullName = null,Object? phone = freezed,Object? email = freezed,Object? instagramHandle = freezed,Object? tags = null,}) {
  return _then(_CreateContactParams(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,instagramHandle: freezed == instagramHandle ? _self.instagramHandle : instagramHandle // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$UpdateContactParams {

@JsonKey(name: 'full_name') String? get fullName; String? get phone; String? get email;@JsonKey(name: 'instagram_handle') String? get instagramHandle; List<String>? get tags;
/// Create a copy of UpdateContactParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateContactParamsCopyWith<UpdateContactParams> get copyWith => _$UpdateContactParamsCopyWithImpl<UpdateContactParams>(this as UpdateContactParams, _$identity);

  /// Serializes this UpdateContactParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdateContactParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateContactParams&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.instagramHandle, _this.instagramHandle) || other.instagramHandle == _this.instagramHandle)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdateContactParams;
  return Object.hash(runtimeType,_this.fullName,_this.phone,_this.email,_this.instagramHandle,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as UpdateContactParams;
  return 'UpdateContactParams(fullName: ${_this.fullName}, phone: ${_this.phone}, email: ${_this.email}, instagramHandle: ${_this.instagramHandle}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $UpdateContactParamsCopyWith<$Res>  {
  factory $UpdateContactParamsCopyWith(UpdateContactParams value, $Res Function(UpdateContactParams) _then) = _$UpdateContactParamsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'full_name') String? fullName, String? phone, String? email,@JsonKey(name: 'instagram_handle') String? instagramHandle, List<String>? tags
});




}
/// @nodoc
class _$UpdateContactParamsCopyWithImpl<$Res>
    implements $UpdateContactParamsCopyWith<$Res> {
  _$UpdateContactParamsCopyWithImpl(this._self, this._then);

  final UpdateContactParams _self;
  final $Res Function(UpdateContactParams) _then;

/// Create a copy of UpdateContactParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fullName = freezed,Object? phone = freezed,Object? email = freezed,Object? instagramHandle = freezed,Object? tags = freezed,}) {
  return _then(UpdateContactParams(
fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,instagramHandle: freezed == instagramHandle ? _self.instagramHandle : instagramHandle // ignore: cast_nullable_to_non_nullable
as String?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateContactParams].
extension UpdateContactParamsPatterns on UpdateContactParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateContactParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateContactParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateContactParams value)  $default,){
final _that = this;
switch (_that) {
case _UpdateContactParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateContactParams value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateContactParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'full_name')  String? fullName,  String? phone,  String? email, @JsonKey(name: 'instagram_handle')  String? instagramHandle,  List<String>? tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateContactParams() when $default != null:
return $default(_that.fullName,_that.phone,_that.email,_that.instagramHandle,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'full_name')  String? fullName,  String? phone,  String? email, @JsonKey(name: 'instagram_handle')  String? instagramHandle,  List<String>? tags)  $default,) {final _that = this;
switch (_that) {
case _UpdateContactParams():
return $default(_that.fullName,_that.phone,_that.email,_that.instagramHandle,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'full_name')  String? fullName,  String? phone,  String? email, @JsonKey(name: 'instagram_handle')  String? instagramHandle,  List<String>? tags)?  $default,) {final _that = this;
switch (_that) {
case _UpdateContactParams() when $default != null:
return $default(_that.fullName,_that.phone,_that.email,_that.instagramHandle,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateContactParams extends UpdateContactParams {
  const _UpdateContactParams({@JsonKey(name: 'full_name') this.fullName, this.phone, this.email, @JsonKey(name: 'instagram_handle') this.instagramHandle,  List<String>? tags}): _tags = tags,super._();
  factory _UpdateContactParams.fromJson(Map<String, dynamic> json) => _$UpdateContactParamsFromJson(json);

@override@JsonKey(name: 'full_name') final  String? fullName;
@override final  String? phone;
@override final  String? email;
@override@JsonKey(name: 'instagram_handle') final  String? instagramHandle;
 final  List<String>? _tags;
@override List<String>? get tags {
  final value = _tags;
  if (value == null) return null;
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of UpdateContactParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateContactParamsCopyWith<_UpdateContactParams> get copyWith => __$UpdateContactParamsCopyWithImpl<_UpdateContactParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateContactParamsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateContactParams&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.instagramHandle, instagramHandle) || other.instagramHandle == instagramHandle)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fullName,phone,email,instagramHandle,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'UpdateContactParams(fullName: $fullName, phone: $phone, email: $email, instagramHandle: $instagramHandle, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$UpdateContactParamsCopyWith<$Res> implements $UpdateContactParamsCopyWith<$Res> {
  factory _$UpdateContactParamsCopyWith(_UpdateContactParams value, $Res Function(_UpdateContactParams) _then) = __$UpdateContactParamsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'full_name') String? fullName, String? phone, String? email,@JsonKey(name: 'instagram_handle') String? instagramHandle, List<String>? tags
});




}
/// @nodoc
class __$UpdateContactParamsCopyWithImpl<$Res>
    implements _$UpdateContactParamsCopyWith<$Res> {
  __$UpdateContactParamsCopyWithImpl(this._self, this._then);

  final _UpdateContactParams _self;
  final $Res Function(_UpdateContactParams) _then;

/// Create a copy of UpdateContactParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fullName = freezed,Object? phone = freezed,Object? email = freezed,Object? instagramHandle = freezed,Object? tags = freezed,}) {
  return _then(_UpdateContactParams(
fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,instagramHandle: freezed == instagramHandle ? _self.instagramHandle : instagramHandle // ignore: cast_nullable_to_non_nullable
as String?,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

// dart format on
