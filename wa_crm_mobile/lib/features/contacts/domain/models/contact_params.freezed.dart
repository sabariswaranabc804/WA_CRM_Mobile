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

 String? get search; String? get status;@JsonKey(name: 'tag_id') int? get tagId; int get page; int get limit;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListContactsParams&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.tagId, _this.tagId) || other.tagId == _this.tagId)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.limit, _this.limit) || other.limit == _this.limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListContactsParams;
  return Object.hash(runtimeType,_this.search,_this.status,_this.tagId,_this.page,_this.limit);
}

@override
String toString() {
  final _this = this as ListContactsParams;
  return 'ListContactsParams(search: ${_this.search}, status: ${_this.status}, tagId: ${_this.tagId}, page: ${_this.page}, limit: ${_this.limit})';
}


}

/// @nodoc
abstract mixin class $ListContactsParamsCopyWith<$Res>  {
  factory $ListContactsParamsCopyWith(ListContactsParams value, $Res Function(ListContactsParams) _then) = _$ListContactsParamsCopyWithImpl;
@useResult
$Res call({
 String? search, String? status,@JsonKey(name: 'tag_id') int? tagId, int page, int limit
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
@pragma('vm:prefer-inline') @override $Res call({Object? search = freezed,Object? status = freezed,Object? tagId = freezed,Object? page = null,Object? limit = null,}) {
  return _then(ListContactsParams(
search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,tagId: freezed == tagId ? _self.tagId : tagId // ignore: cast_nullable_to_non_nullable
as int?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? search,  String? status, @JsonKey(name: 'tag_id')  int? tagId,  int page,  int limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListContactsParams() when $default != null:
return $default(_that.search,_that.status,_that.tagId,_that.page,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? search,  String? status, @JsonKey(name: 'tag_id')  int? tagId,  int page,  int limit)  $default,) {final _that = this;
switch (_that) {
case _ListContactsParams():
return $default(_that.search,_that.status,_that.tagId,_that.page,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? search,  String? status, @JsonKey(name: 'tag_id')  int? tagId,  int page,  int limit)?  $default,) {final _that = this;
switch (_that) {
case _ListContactsParams() when $default != null:
return $default(_that.search,_that.status,_that.tagId,_that.page,_that.limit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListContactsParams implements ListContactsParams {
  const _ListContactsParams({this.search, this.status, @JsonKey(name: 'tag_id') this.tagId, this.page = 1, this.limit = 30});
  factory _ListContactsParams.fromJson(Map<String, dynamic> json) => _$ListContactsParamsFromJson(json);

@override final  String? search;
@override final  String? status;
@override@JsonKey(name: 'tag_id') final  int? tagId;
@override@JsonKey() final  int page;
@override@JsonKey() final  int limit;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListContactsParams&&(identical(other.search, search) || other.search == search)&&(identical(other.status, status) || other.status == status)&&(identical(other.tagId, tagId) || other.tagId == tagId)&&(identical(other.page, page) || other.page == page)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,search,status,tagId,page,limit);
}

@override
String toString() {
    return 'ListContactsParams(search: $search, status: $status, tagId: $tagId, page: $page, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$ListContactsParamsCopyWith<$Res> implements $ListContactsParamsCopyWith<$Res> {
  factory _$ListContactsParamsCopyWith(_ListContactsParams value, $Res Function(_ListContactsParams) _then) = __$ListContactsParamsCopyWithImpl;
@override @useResult
$Res call({
 String? search, String? status,@JsonKey(name: 'tag_id') int? tagId, int page, int limit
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
@override @pragma('vm:prefer-inline') $Res call({Object? search = freezed,Object? status = freezed,Object? tagId = freezed,Object? page = null,Object? limit = null,}) {
  return _then(_ListContactsParams(
search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,tagId: freezed == tagId ? _self.tagId : tagId // ignore: cast_nullable_to_non_nullable
as int?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CreateContactParams {

 String get phone;@JsonKey(name: 'first_name') String? get firstName;@JsonKey(name: 'last_name') String? get lastName; String? get email; List<int> get tags;@JsonKey(name: 'custom_fields') Map<String, dynamic> get customFields;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateContactParams&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.email, _this.email) || other.email == _this.email)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.customFields, _this.customFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateContactParams;
  return Object.hash(runtimeType,_this.phone,_this.firstName,_this.lastName,_this.email,const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.customFields));
}

@override
String toString() {
  final _this = this as CreateContactParams;
  return 'CreateContactParams(phone: ${_this.phone}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, email: ${_this.email}, tags: ${_this.tags}, customFields: ${_this.customFields})';
}


}

/// @nodoc
abstract mixin class $CreateContactParamsCopyWith<$Res>  {
  factory $CreateContactParamsCopyWith(CreateContactParams value, $Res Function(CreateContactParams) _then) = _$CreateContactParamsCopyWithImpl;
@useResult
$Res call({
 String phone,@JsonKey(name: 'first_name') String? firstName,@JsonKey(name: 'last_name') String? lastName, String? email, List<int> tags,@JsonKey(name: 'custom_fields') Map<String, dynamic> customFields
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
@pragma('vm:prefer-inline') @override $Res call({Object? phone = null,Object? firstName = freezed,Object? lastName = freezed,Object? email = freezed,Object? tags = null,Object? customFields = null,}) {
  return _then(CreateContactParams(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<int>,customFields: null == customFields ? _self.customFields : customFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phone, @JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName,  String? email,  List<int> tags, @JsonKey(name: 'custom_fields')  Map<String, dynamic> customFields)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateContactParams() when $default != null:
return $default(_that.phone,_that.firstName,_that.lastName,_that.email,_that.tags,_that.customFields);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phone, @JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName,  String? email,  List<int> tags, @JsonKey(name: 'custom_fields')  Map<String, dynamic> customFields)  $default,) {final _that = this;
switch (_that) {
case _CreateContactParams():
return $default(_that.phone,_that.firstName,_that.lastName,_that.email,_that.tags,_that.customFields);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phone, @JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName,  String? email,  List<int> tags, @JsonKey(name: 'custom_fields')  Map<String, dynamic> customFields)?  $default,) {final _that = this;
switch (_that) {
case _CreateContactParams() when $default != null:
return $default(_that.phone,_that.firstName,_that.lastName,_that.email,_that.tags,_that.customFields);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateContactParams implements CreateContactParams {
  const _CreateContactParams({required this.phone, @JsonKey(name: 'first_name') this.firstName, @JsonKey(name: 'last_name') this.lastName, this.email,  List<int> tags = const [], @JsonKey(name: 'custom_fields')  Map<String, dynamic> customFields = const {}}): _tags = tags,_customFields = customFields;
  factory _CreateContactParams.fromJson(Map<String, dynamic> json) => _$CreateContactParamsFromJson(json);

@override final  String phone;
@override@JsonKey(name: 'first_name') final  String? firstName;
@override@JsonKey(name: 'last_name') final  String? lastName;
@override final  String? email;
 final  List<int> _tags;
@override@JsonKey() List<int> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  Map<String, dynamic> _customFields;
@override@JsonKey(name: 'custom_fields') Map<String, dynamic> get customFields {
  if (_customFields is EqualUnmodifiableMapView) return _customFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_customFields);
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateContactParams&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.customFields, _customFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,phone,firstName,lastName,email,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_customFields));
}

@override
String toString() {
    return 'CreateContactParams(phone: $phone, firstName: $firstName, lastName: $lastName, email: $email, tags: $tags, customFields: $customFields)';
}


}

/// @nodoc
abstract mixin class _$CreateContactParamsCopyWith<$Res> implements $CreateContactParamsCopyWith<$Res> {
  factory _$CreateContactParamsCopyWith(_CreateContactParams value, $Res Function(_CreateContactParams) _then) = __$CreateContactParamsCopyWithImpl;
@override @useResult
$Res call({
 String phone,@JsonKey(name: 'first_name') String? firstName,@JsonKey(name: 'last_name') String? lastName, String? email, List<int> tags,@JsonKey(name: 'custom_fields') Map<String, dynamic> customFields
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
@override @pragma('vm:prefer-inline') $Res call({Object? phone = null,Object? firstName = freezed,Object? lastName = freezed,Object? email = freezed,Object? tags = null,Object? customFields = null,}) {
  return _then(_CreateContactParams(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<int>,customFields: null == customFields ? _self._customFields : customFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$UpdateContactParams {

@JsonKey(name: 'first_name') String? get firstName;@JsonKey(name: 'last_name') String? get lastName; String? get phone; String? get email; List<int>? get tags;@JsonKey(name: 'custom_fields') Map<String, dynamic>? get customFields;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateContactParams&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.customFields, _this.customFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdateContactParams;
  return Object.hash(runtimeType,_this.firstName,_this.lastName,_this.phone,_this.email,const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.customFields));
}

@override
String toString() {
  final _this = this as UpdateContactParams;
  return 'UpdateContactParams(firstName: ${_this.firstName}, lastName: ${_this.lastName}, phone: ${_this.phone}, email: ${_this.email}, tags: ${_this.tags}, customFields: ${_this.customFields})';
}


}

/// @nodoc
abstract mixin class $UpdateContactParamsCopyWith<$Res>  {
  factory $UpdateContactParamsCopyWith(UpdateContactParams value, $Res Function(UpdateContactParams) _then) = _$UpdateContactParamsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'first_name') String? firstName,@JsonKey(name: 'last_name') String? lastName, String? phone, String? email, List<int>? tags,@JsonKey(name: 'custom_fields') Map<String, dynamic>? customFields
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
@pragma('vm:prefer-inline') @override $Res call({Object? firstName = freezed,Object? lastName = freezed,Object? phone = freezed,Object? email = freezed,Object? tags = freezed,Object? customFields = freezed,}) {
  return _then(UpdateContactParams(
firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<int>?,customFields: freezed == customFields ? _self.customFields : customFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName,  String? phone,  String? email,  List<int>? tags, @JsonKey(name: 'custom_fields')  Map<String, dynamic>? customFields)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateContactParams() when $default != null:
return $default(_that.firstName,_that.lastName,_that.phone,_that.email,_that.tags,_that.customFields);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName,  String? phone,  String? email,  List<int>? tags, @JsonKey(name: 'custom_fields')  Map<String, dynamic>? customFields)  $default,) {final _that = this;
switch (_that) {
case _UpdateContactParams():
return $default(_that.firstName,_that.lastName,_that.phone,_that.email,_that.tags,_that.customFields);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName,  String? phone,  String? email,  List<int>? tags, @JsonKey(name: 'custom_fields')  Map<String, dynamic>? customFields)?  $default,) {final _that = this;
switch (_that) {
case _UpdateContactParams() when $default != null:
return $default(_that.firstName,_that.lastName,_that.phone,_that.email,_that.tags,_that.customFields);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateContactParams extends UpdateContactParams {
  const _UpdateContactParams({@JsonKey(name: 'first_name') this.firstName, @JsonKey(name: 'last_name') this.lastName, this.phone, this.email,  List<int>? tags, @JsonKey(name: 'custom_fields')  Map<String, dynamic>? customFields}): _tags = tags,_customFields = customFields,super._();
  factory _UpdateContactParams.fromJson(Map<String, dynamic> json) => _$UpdateContactParamsFromJson(json);

@override@JsonKey(name: 'first_name') final  String? firstName;
@override@JsonKey(name: 'last_name') final  String? lastName;
@override final  String? phone;
@override final  String? email;
 final  List<int>? _tags;
@override List<int>? get tags {
  final value = _tags;
  if (value == null) return null;
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  Map<String, dynamic>? _customFields;
@override@JsonKey(name: 'custom_fields') Map<String, dynamic>? get customFields {
  final value = _customFields;
  if (value == null) return null;
  if (_customFields is EqualUnmodifiableMapView) return _customFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateContactParams&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.customFields, _customFields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,firstName,lastName,phone,email,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_customFields));
}

@override
String toString() {
    return 'UpdateContactParams(firstName: $firstName, lastName: $lastName, phone: $phone, email: $email, tags: $tags, customFields: $customFields)';
}


}

/// @nodoc
abstract mixin class _$UpdateContactParamsCopyWith<$Res> implements $UpdateContactParamsCopyWith<$Res> {
  factory _$UpdateContactParamsCopyWith(_UpdateContactParams value, $Res Function(_UpdateContactParams) _then) = __$UpdateContactParamsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'first_name') String? firstName,@JsonKey(name: 'last_name') String? lastName, String? phone, String? email, List<int>? tags,@JsonKey(name: 'custom_fields') Map<String, dynamic>? customFields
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
@override @pragma('vm:prefer-inline') $Res call({Object? firstName = freezed,Object? lastName = freezed,Object? phone = freezed,Object? email = freezed,Object? tags = freezed,Object? customFields = freezed,}) {
  return _then(_UpdateContactParams(
firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<int>?,customFields: freezed == customFields ? _self._customFields : customFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
