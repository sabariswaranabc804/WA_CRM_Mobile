// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContactTag {

@JsonKey(fromJson: asInt) int get id; String get name; String? get color;
/// Create a copy of ContactTag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactTagCopyWith<ContactTag> get copyWith => _$ContactTagCopyWithImpl<ContactTag>(this as ContactTag, _$identity);

  /// Serializes this ContactTag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ContactTag;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactTag&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContactTag;
  return Object.hash(runtimeType,_this.id,_this.name,_this.color);
}

@override
String toString() {
  final _this = this as ContactTag;
  return 'ContactTag(id: ${_this.id}, name: ${_this.name}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $ContactTagCopyWith<$Res>  {
  factory $ContactTagCopyWith(ContactTag value, $Res Function(ContactTag) _then) = _$ContactTagCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: asInt) int id, String name, String? color
});




}
/// @nodoc
class _$ContactTagCopyWithImpl<$Res>
    implements $ContactTagCopyWith<$Res> {
  _$ContactTagCopyWithImpl(this._self, this._then);

  final ContactTag _self;
  final $Res Function(ContactTag) _then;

/// Create a copy of ContactTag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? color = freezed,}) {
  return _then(ContactTag(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactTag].
extension ContactTagPatterns on ContactTag {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactTag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactTag() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactTag value)  $default,){
final _that = this;
switch (_that) {
case _ContactTag():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactTag value)?  $default,){
final _that = this;
switch (_that) {
case _ContactTag() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id,  String name,  String? color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactTag() when $default != null:
return $default(_that.id,_that.name,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id,  String name,  String? color)  $default,) {final _that = this;
switch (_that) {
case _ContactTag():
return $default(_that.id,_that.name,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: asInt)  int id,  String name,  String? color)?  $default,) {final _that = this;
switch (_that) {
case _ContactTag() when $default != null:
return $default(_that.id,_that.name,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContactTag implements ContactTag {
  const _ContactTag({@JsonKey(fromJson: asInt) required this.id, required this.name, this.color});
  factory _ContactTag.fromJson(Map<String, dynamic> json) => _$ContactTagFromJson(json);

@override@JsonKey(fromJson: asInt) final  int id;
@override final  String name;
@override final  String? color;

/// Create a copy of ContactTag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactTagCopyWith<_ContactTag> get copyWith => __$ContactTagCopyWithImpl<_ContactTag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactTagToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactTag&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,color);
}

@override
String toString() {
    return 'ContactTag(id: $id, name: $name, color: $color)';
}


}

/// @nodoc
abstract mixin class _$ContactTagCopyWith<$Res> implements $ContactTagCopyWith<$Res> {
  factory _$ContactTagCopyWith(_ContactTag value, $Res Function(_ContactTag) _then) = __$ContactTagCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: asInt) int id, String name, String? color
});




}
/// @nodoc
class __$ContactTagCopyWithImpl<$Res>
    implements _$ContactTagCopyWith<$Res> {
  __$ContactTagCopyWithImpl(this._self, this._then);

  final _ContactTag _self;
  final $Res Function(_ContactTag) _then;

/// Create a copy of ContactTag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? color = freezed,}) {
  return _then(_ContactTag(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Contact {

@JsonKey(fromJson: asInt) int get id;@JsonKey(name: 'first_name') String? get firstName;@JsonKey(name: 'last_name') String? get lastName; String? get name; String get phone; String? get email; String get status;@JsonKey(name: 'opted_out', fromJson: asBool) bool get optedOut;@JsonKey(name: 'channel_account_id', fromJson: asIntOrNull) int? get channelAccountId; List<ContactTag> get tags;@JsonKey(name: 'custom_fields') Map<String, dynamic> get customFields;@JsonKey(name: 'field_access') FieldAccessInfo? get fieldAccess;@JsonKey(name: 'created_at') String? get createdAt;
/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactCopyWith<Contact> get copyWith => _$ContactCopyWithImpl<Contact>(this as Contact, _$identity);

  /// Serializes this Contact to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Contact;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Contact&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.optedOut, _this.optedOut) || other.optedOut == _this.optedOut)&&(identical(other.channelAccountId, _this.channelAccountId) || other.channelAccountId == _this.channelAccountId)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.customFields, _this.customFields)&&(identical(other.fieldAccess, _this.fieldAccess) || other.fieldAccess == _this.fieldAccess)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Contact;
  return Object.hash(runtimeType,_this.id,_this.firstName,_this.lastName,_this.name,_this.phone,_this.email,_this.status,_this.optedOut,_this.channelAccountId,const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.customFields),_this.fieldAccess,_this.createdAt);
}

@override
String toString() {
  final _this = this as Contact;
  return 'Contact(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, name: ${_this.name}, phone: ${_this.phone}, email: ${_this.email}, status: ${_this.status}, optedOut: ${_this.optedOut}, channelAccountId: ${_this.channelAccountId}, tags: ${_this.tags}, customFields: ${_this.customFields}, fieldAccess: ${_this.fieldAccess}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $ContactCopyWith<$Res>  {
  factory $ContactCopyWith(Contact value, $Res Function(Contact) _then) = _$ContactCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: asInt) int id,@JsonKey(name: 'first_name') String? firstName,@JsonKey(name: 'last_name') String? lastName, String? name, String phone, String? email, String status,@JsonKey(name: 'opted_out', fromJson: asBool) bool optedOut,@JsonKey(name: 'channel_account_id', fromJson: asIntOrNull) int? channelAccountId, List<ContactTag> tags,@JsonKey(name: 'custom_fields') Map<String, dynamic> customFields,@JsonKey(name: 'field_access') FieldAccessInfo? fieldAccess,@JsonKey(name: 'created_at') String? createdAt
});


$FieldAccessInfoCopyWith<$Res>? get fieldAccess;

}
/// @nodoc
class _$ContactCopyWithImpl<$Res>
    implements $ContactCopyWith<$Res> {
  _$ContactCopyWithImpl(this._self, this._then);

  final Contact _self;
  final $Res Function(Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? firstName = freezed,Object? lastName = freezed,Object? name = freezed,Object? phone = null,Object? email = freezed,Object? status = null,Object? optedOut = null,Object? channelAccountId = freezed,Object? tags = null,Object? customFields = null,Object? fieldAccess = freezed,Object? createdAt = freezed,}) {
  return _then(Contact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,optedOut: null == optedOut ? _self.optedOut : optedOut // ignore: cast_nullable_to_non_nullable
as bool,channelAccountId: freezed == channelAccountId ? _self.channelAccountId : channelAccountId // ignore: cast_nullable_to_non_nullable
as int?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<ContactTag>,customFields: null == customFields ? _self.customFields : customFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,fieldAccess: freezed == fieldAccess ? _self.fieldAccess : fieldAccess // ignore: cast_nullable_to_non_nullable
as FieldAccessInfo?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldAccessInfoCopyWith<$Res>? get fieldAccess {
    if (_self.fieldAccess == null) {
    return null;
  }

  return $FieldAccessInfoCopyWith<$Res>(_self.fieldAccess!, (value) {
    return _then(_self.copyWith(fieldAccess: value));
  });
}
}


/// Adds pattern-matching-related methods to [Contact].
extension ContactPatterns on Contact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Contact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Contact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Contact value)  $default,){
final _that = this;
switch (_that) {
case _Contact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Contact value)?  $default,){
final _that = this;
switch (_that) {
case _Contact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id, @JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName,  String? name,  String phone,  String? email,  String status, @JsonKey(name: 'opted_out', fromJson: asBool)  bool optedOut, @JsonKey(name: 'channel_account_id', fromJson: asIntOrNull)  int? channelAccountId,  List<ContactTag> tags, @JsonKey(name: 'custom_fields')  Map<String, dynamic> customFields, @JsonKey(name: 'field_access')  FieldAccessInfo? fieldAccess, @JsonKey(name: 'created_at')  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.name,_that.phone,_that.email,_that.status,_that.optedOut,_that.channelAccountId,_that.tags,_that.customFields,_that.fieldAccess,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id, @JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName,  String? name,  String phone,  String? email,  String status, @JsonKey(name: 'opted_out', fromJson: asBool)  bool optedOut, @JsonKey(name: 'channel_account_id', fromJson: asIntOrNull)  int? channelAccountId,  List<ContactTag> tags, @JsonKey(name: 'custom_fields')  Map<String, dynamic> customFields, @JsonKey(name: 'field_access')  FieldAccessInfo? fieldAccess, @JsonKey(name: 'created_at')  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Contact():
return $default(_that.id,_that.firstName,_that.lastName,_that.name,_that.phone,_that.email,_that.status,_that.optedOut,_that.channelAccountId,_that.tags,_that.customFields,_that.fieldAccess,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: asInt)  int id, @JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName,  String? name,  String phone,  String? email,  String status, @JsonKey(name: 'opted_out', fromJson: asBool)  bool optedOut, @JsonKey(name: 'channel_account_id', fromJson: asIntOrNull)  int? channelAccountId,  List<ContactTag> tags, @JsonKey(name: 'custom_fields')  Map<String, dynamic> customFields, @JsonKey(name: 'field_access')  FieldAccessInfo? fieldAccess, @JsonKey(name: 'created_at')  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.name,_that.phone,_that.email,_that.status,_that.optedOut,_that.channelAccountId,_that.tags,_that.customFields,_that.fieldAccess,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Contact extends Contact {
  const _Contact({@JsonKey(fromJson: asInt) required this.id, @JsonKey(name: 'first_name') this.firstName, @JsonKey(name: 'last_name') this.lastName, this.name, required this.phone, this.email, this.status = 'active', @JsonKey(name: 'opted_out', fromJson: asBool) this.optedOut = false, @JsonKey(name: 'channel_account_id', fromJson: asIntOrNull) this.channelAccountId,  List<ContactTag> tags = const [], @JsonKey(name: 'custom_fields')  Map<String, dynamic> customFields = const {}, @JsonKey(name: 'field_access') this.fieldAccess, @JsonKey(name: 'created_at') this.createdAt}): _tags = tags,_customFields = customFields,super._();
  factory _Contact.fromJson(Map<String, dynamic> json) => _$ContactFromJson(json);

@override@JsonKey(fromJson: asInt) final  int id;
@override@JsonKey(name: 'first_name') final  String? firstName;
@override@JsonKey(name: 'last_name') final  String? lastName;
@override final  String? name;
@override final  String phone;
@override final  String? email;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'opted_out', fromJson: asBool) final  bool optedOut;
@override@JsonKey(name: 'channel_account_id', fromJson: asIntOrNull) final  int? channelAccountId;
 final  List<ContactTag> _tags;
@override@JsonKey() List<ContactTag> get tags {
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

@override@JsonKey(name: 'field_access') final  FieldAccessInfo? fieldAccess;
@override@JsonKey(name: 'created_at') final  String? createdAt;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactCopyWith<_Contact> get copyWith => __$ContactCopyWithImpl<_Contact>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Contact&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.status, status) || other.status == status)&&(identical(other.optedOut, optedOut) || other.optedOut == optedOut)&&(identical(other.channelAccountId, channelAccountId) || other.channelAccountId == channelAccountId)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.customFields, _customFields)&&(identical(other.fieldAccess, fieldAccess) || other.fieldAccess == fieldAccess)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,firstName,lastName,name,phone,email,status,optedOut,channelAccountId,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_customFields),fieldAccess,createdAt);
}

@override
String toString() {
    return 'Contact(id: $id, firstName: $firstName, lastName: $lastName, name: $name, phone: $phone, email: $email, status: $status, optedOut: $optedOut, channelAccountId: $channelAccountId, tags: $tags, customFields: $customFields, fieldAccess: $fieldAccess, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ContactCopyWith<$Res> implements $ContactCopyWith<$Res> {
  factory _$ContactCopyWith(_Contact value, $Res Function(_Contact) _then) = __$ContactCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: asInt) int id,@JsonKey(name: 'first_name') String? firstName,@JsonKey(name: 'last_name') String? lastName, String? name, String phone, String? email, String status,@JsonKey(name: 'opted_out', fromJson: asBool) bool optedOut,@JsonKey(name: 'channel_account_id', fromJson: asIntOrNull) int? channelAccountId, List<ContactTag> tags,@JsonKey(name: 'custom_fields') Map<String, dynamic> customFields,@JsonKey(name: 'field_access') FieldAccessInfo? fieldAccess,@JsonKey(name: 'created_at') String? createdAt
});


@override $FieldAccessInfoCopyWith<$Res>? get fieldAccess;

}
/// @nodoc
class __$ContactCopyWithImpl<$Res>
    implements _$ContactCopyWith<$Res> {
  __$ContactCopyWithImpl(this._self, this._then);

  final _Contact _self;
  final $Res Function(_Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? firstName = freezed,Object? lastName = freezed,Object? name = freezed,Object? phone = null,Object? email = freezed,Object? status = null,Object? optedOut = null,Object? channelAccountId = freezed,Object? tags = null,Object? customFields = null,Object? fieldAccess = freezed,Object? createdAt = freezed,}) {
  return _then(_Contact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,optedOut: null == optedOut ? _self.optedOut : optedOut // ignore: cast_nullable_to_non_nullable
as bool,channelAccountId: freezed == channelAccountId ? _self.channelAccountId : channelAccountId // ignore: cast_nullable_to_non_nullable
as int?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<ContactTag>,customFields: null == customFields ? _self._customFields : customFields // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,fieldAccess: freezed == fieldAccess ? _self.fieldAccess : fieldAccess // ignore: cast_nullable_to_non_nullable
as FieldAccessInfo?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldAccessInfoCopyWith<$Res>? get fieldAccess {
    if (_self.fieldAccess == null) {
    return null;
  }

  return $FieldAccessInfoCopyWith<$Res>(_self.fieldAccess!, (value) {
    return _then(_self.copyWith(fieldAccess: value));
  });
}
}


/// @nodoc
mixin _$ContactsPagedResponse {

 List<Contact> get data; ChatPagination? get pagination;
/// Create a copy of ContactsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactsPagedResponseCopyWith<ContactsPagedResponse> get copyWith => _$ContactsPagedResponseCopyWithImpl<ContactsPagedResponse>(this as ContactsPagedResponse, _$identity);

  /// Serializes this ContactsPagedResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ContactsPagedResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactsPagedResponse&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.pagination, _this.pagination) || other.pagination == _this.pagination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContactsPagedResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.data),_this.pagination);
}

@override
String toString() {
  final _this = this as ContactsPagedResponse;
  return 'ContactsPagedResponse(data: ${_this.data}, pagination: ${_this.pagination})';
}


}

/// @nodoc
abstract mixin class $ContactsPagedResponseCopyWith<$Res>  {
  factory $ContactsPagedResponseCopyWith(ContactsPagedResponse value, $Res Function(ContactsPagedResponse) _then) = _$ContactsPagedResponseCopyWithImpl;
@useResult
$Res call({
 List<Contact> data, ChatPagination? pagination
});


$ChatPaginationCopyWith<$Res>? get pagination;

}
/// @nodoc
class _$ContactsPagedResponseCopyWithImpl<$Res>
    implements $ContactsPagedResponseCopyWith<$Res> {
  _$ContactsPagedResponseCopyWithImpl(this._self, this._then);

  final ContactsPagedResponse _self;
  final $Res Function(ContactsPagedResponse) _then;

/// Create a copy of ContactsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? pagination = freezed,}) {
  return _then(ContactsPagedResponse(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<Contact>,pagination: freezed == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as ChatPagination?,
  ));
}
/// Create a copy of ContactsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatPaginationCopyWith<$Res>? get pagination {
    if (_self.pagination == null) {
    return null;
  }

  return $ChatPaginationCopyWith<$Res>(_self.pagination!, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}


/// Adds pattern-matching-related methods to [ContactsPagedResponse].
extension ContactsPagedResponsePatterns on ContactsPagedResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactsPagedResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactsPagedResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactsPagedResponse value)  $default,){
final _that = this;
switch (_that) {
case _ContactsPagedResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactsPagedResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ContactsPagedResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Contact> data,  ChatPagination? pagination)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactsPagedResponse() when $default != null:
return $default(_that.data,_that.pagination);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Contact> data,  ChatPagination? pagination)  $default,) {final _that = this;
switch (_that) {
case _ContactsPagedResponse():
return $default(_that.data,_that.pagination);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Contact> data,  ChatPagination? pagination)?  $default,) {final _that = this;
switch (_that) {
case _ContactsPagedResponse() when $default != null:
return $default(_that.data,_that.pagination);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContactsPagedResponse implements ContactsPagedResponse {
  const _ContactsPagedResponse({ List<Contact> data = const [], this.pagination}): _data = data;
  factory _ContactsPagedResponse.fromJson(Map<String, dynamic> json) => _$ContactsPagedResponseFromJson(json);

 final  List<Contact> _data;
@override@JsonKey() List<Contact> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  ChatPagination? pagination;

/// Create a copy of ContactsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactsPagedResponseCopyWith<_ContactsPagedResponse> get copyWith => __$ContactsPagedResponseCopyWithImpl<_ContactsPagedResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactsPagedResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactsPagedResponse&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.pagination, pagination) || other.pagination == pagination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),pagination);
}

@override
String toString() {
    return 'ContactsPagedResponse(data: $data, pagination: $pagination)';
}


}

/// @nodoc
abstract mixin class _$ContactsPagedResponseCopyWith<$Res> implements $ContactsPagedResponseCopyWith<$Res> {
  factory _$ContactsPagedResponseCopyWith(_ContactsPagedResponse value, $Res Function(_ContactsPagedResponse) _then) = __$ContactsPagedResponseCopyWithImpl;
@override @useResult
$Res call({
 List<Contact> data, ChatPagination? pagination
});


@override $ChatPaginationCopyWith<$Res>? get pagination;

}
/// @nodoc
class __$ContactsPagedResponseCopyWithImpl<$Res>
    implements _$ContactsPagedResponseCopyWith<$Res> {
  __$ContactsPagedResponseCopyWithImpl(this._self, this._then);

  final _ContactsPagedResponse _self;
  final $Res Function(_ContactsPagedResponse) _then;

/// Create a copy of ContactsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? pagination = freezed,}) {
  return _then(_ContactsPagedResponse(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<Contact>,pagination: freezed == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as ChatPagination?,
  ));
}

/// Create a copy of ContactsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatPaginationCopyWith<$Res>? get pagination {
    if (_self.pagination == null) {
    return null;
  }

  return $ChatPaginationCopyWith<$Res>(_self.pagination!, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}

// dart format on
