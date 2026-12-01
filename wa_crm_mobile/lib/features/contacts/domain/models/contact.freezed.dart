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

@JsonKey(fromJson: _stringFromJson) String get id; String get name; String? get color;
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
@JsonKey(fromJson: _stringFromJson) String id, String name, String? color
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
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id,  String name,  String? color)?  $default,{required TResult orElse(),}) {final _that = this;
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id,  String name,  String? color)  $default,) {final _that = this;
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _stringFromJson)  String id,  String name,  String? color)?  $default,) {final _that = this;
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
  const _ContactTag({@JsonKey(fromJson: _stringFromJson) required this.id, required this.name, this.color});
  factory _ContactTag.fromJson(Map<String, dynamic> json) => _$ContactTagFromJson(json);

@override@JsonKey(fromJson: _stringFromJson) final  String id;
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
@JsonKey(fromJson: _stringFromJson) String id, String name, String? color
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
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ContactFieldAccess {

 String get reveal; bool get revealed; String get phone; String get email;
/// Create a copy of ContactFieldAccess
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactFieldAccessCopyWith<ContactFieldAccess> get copyWith => _$ContactFieldAccessCopyWithImpl<ContactFieldAccess>(this as ContactFieldAccess, _$identity);

  /// Serializes this ContactFieldAccess to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ContactFieldAccess;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactFieldAccess&&(identical(other.reveal, _this.reveal) || other.reveal == _this.reveal)&&(identical(other.revealed, _this.revealed) || other.revealed == _this.revealed)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContactFieldAccess;
  return Object.hash(runtimeType,_this.reveal,_this.revealed,_this.phone,_this.email);
}

@override
String toString() {
  final _this = this as ContactFieldAccess;
  return 'ContactFieldAccess(reveal: ${_this.reveal}, revealed: ${_this.revealed}, phone: ${_this.phone}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $ContactFieldAccessCopyWith<$Res>  {
  factory $ContactFieldAccessCopyWith(ContactFieldAccess value, $Res Function(ContactFieldAccess) _then) = _$ContactFieldAccessCopyWithImpl;
@useResult
$Res call({
 String reveal, bool revealed, String phone, String email
});




}
/// @nodoc
class _$ContactFieldAccessCopyWithImpl<$Res>
    implements $ContactFieldAccessCopyWith<$Res> {
  _$ContactFieldAccessCopyWithImpl(this._self, this._then);

  final ContactFieldAccess _self;
  final $Res Function(ContactFieldAccess) _then;

/// Create a copy of ContactFieldAccess
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reveal = null,Object? revealed = null,Object? phone = null,Object? email = null,}) {
  return _then(ContactFieldAccess(
reveal: null == reveal ? _self.reveal : reveal // ignore: cast_nullable_to_non_nullable
as String,revealed: null == revealed ? _self.revealed : revealed // ignore: cast_nullable_to_non_nullable
as bool,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactFieldAccess].
extension ContactFieldAccessPatterns on ContactFieldAccess {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactFieldAccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactFieldAccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactFieldAccess value)  $default,){
final _that = this;
switch (_that) {
case _ContactFieldAccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactFieldAccess value)?  $default,){
final _that = this;
switch (_that) {
case _ContactFieldAccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String reveal,  bool revealed,  String phone,  String email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactFieldAccess() when $default != null:
return $default(_that.reveal,_that.revealed,_that.phone,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String reveal,  bool revealed,  String phone,  String email)  $default,) {final _that = this;
switch (_that) {
case _ContactFieldAccess():
return $default(_that.reveal,_that.revealed,_that.phone,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String reveal,  bool revealed,  String phone,  String email)?  $default,) {final _that = this;
switch (_that) {
case _ContactFieldAccess() when $default != null:
return $default(_that.reveal,_that.revealed,_that.phone,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContactFieldAccess implements ContactFieldAccess {
  const _ContactFieldAccess({this.reveal = 'none', this.revealed = false, this.phone = 'full', this.email = 'full'});
  factory _ContactFieldAccess.fromJson(Map<String, dynamic> json) => _$ContactFieldAccessFromJson(json);

@override@JsonKey() final  String reveal;
@override@JsonKey() final  bool revealed;
@override@JsonKey() final  String phone;
@override@JsonKey() final  String email;

/// Create a copy of ContactFieldAccess
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactFieldAccessCopyWith<_ContactFieldAccess> get copyWith => __$ContactFieldAccessCopyWithImpl<_ContactFieldAccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactFieldAccessToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactFieldAccess&&(identical(other.reveal, reveal) || other.reveal == reveal)&&(identical(other.revealed, revealed) || other.revealed == revealed)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,reveal,revealed,phone,email);
}

@override
String toString() {
    return 'ContactFieldAccess(reveal: $reveal, revealed: $revealed, phone: $phone, email: $email)';
}


}

/// @nodoc
abstract mixin class _$ContactFieldAccessCopyWith<$Res> implements $ContactFieldAccessCopyWith<$Res> {
  factory _$ContactFieldAccessCopyWith(_ContactFieldAccess value, $Res Function(_ContactFieldAccess) _then) = __$ContactFieldAccessCopyWithImpl;
@override @useResult
$Res call({
 String reveal, bool revealed, String phone, String email
});




}
/// @nodoc
class __$ContactFieldAccessCopyWithImpl<$Res>
    implements _$ContactFieldAccessCopyWith<$Res> {
  __$ContactFieldAccessCopyWithImpl(this._self, this._then);

  final _ContactFieldAccess _self;
  final $Res Function(_ContactFieldAccess) _then;

/// Create a copy of ContactFieldAccess
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reveal = null,Object? revealed = null,Object? phone = null,Object? email = null,}) {
  return _then(_ContactFieldAccess(
reveal: null == reveal ? _self.reveal : reveal // ignore: cast_nullable_to_non_nullable
as String,revealed: null == revealed ? _self.revealed : revealed // ignore: cast_nullable_to_non_nullable
as bool,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Contact {

@JsonKey(fromJson: _stringFromJson) String get id;@JsonKey(name: 'tenant_id', fromJson: _stringFromJson) String get tenantId;@JsonKey(name: 'full_name') String? get fullName;@JsonKey(name: 'first_name') String? get firstName;@JsonKey(name: 'last_name') String? get lastName; String? get name; String get phone; String? get email;@JsonKey(name: 'instagram_handle') String? get instagramHandle;@JsonKey(name: 'opted_out_whatsapp', fromJson: asBool) bool get optedOutWhatsapp;@JsonKey(name: 'opted_out', fromJson: asBool) bool get optedOutLegacy;@JsonKey(name: 'is_active', fromJson: asBool) bool get isActive;@JsonKey(fromJson: _tagsFromJson) List<String> get tags;@JsonKey(fromJson: _mapFromJson) Map<String, dynamic> get attributes;@JsonKey(name: 'field_access', fromJson: _fieldAccessFromJson) ContactFieldAccess? get fieldAccess;@JsonKey(name: 'created_at') String? get createdAt;@JsonKey(name: 'updated_at') String? get updatedAt;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Contact&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tenantId, _this.tenantId) || other.tenantId == _this.tenantId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.instagramHandle, _this.instagramHandle) || other.instagramHandle == _this.instagramHandle)&&(identical(other.optedOutWhatsapp, _this.optedOutWhatsapp) || other.optedOutWhatsapp == _this.optedOutWhatsapp)&&(identical(other.optedOutLegacy, _this.optedOutLegacy) || other.optedOutLegacy == _this.optedOutLegacy)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.attributes, _this.attributes)&&(identical(other.fieldAccess, _this.fieldAccess) || other.fieldAccess == _this.fieldAccess)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Contact;
  return Object.hash(runtimeType,_this.id,_this.tenantId,_this.fullName,_this.firstName,_this.lastName,_this.name,_this.phone,_this.email,_this.instagramHandle,_this.optedOutWhatsapp,_this.optedOutLegacy,_this.isActive,const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.attributes),_this.fieldAccess,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as Contact;
  return 'Contact(id: ${_this.id}, tenantId: ${_this.tenantId}, fullName: ${_this.fullName}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, name: ${_this.name}, phone: ${_this.phone}, email: ${_this.email}, instagramHandle: ${_this.instagramHandle}, optedOutWhatsapp: ${_this.optedOutWhatsapp}, optedOutLegacy: ${_this.optedOutLegacy}, isActive: ${_this.isActive}, tags: ${_this.tags}, attributes: ${_this.attributes}, fieldAccess: ${_this.fieldAccess}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ContactCopyWith<$Res>  {
  factory $ContactCopyWith(Contact value, $Res Function(Contact) _then) = _$ContactCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id,@JsonKey(name: 'tenant_id', fromJson: _stringFromJson) String tenantId,@JsonKey(name: 'full_name') String? fullName,@JsonKey(name: 'first_name') String? firstName,@JsonKey(name: 'last_name') String? lastName, String? name, String phone, String? email,@JsonKey(name: 'instagram_handle') String? instagramHandle,@JsonKey(name: 'opted_out_whatsapp', fromJson: asBool) bool optedOutWhatsapp,@JsonKey(name: 'opted_out', fromJson: asBool) bool optedOutLegacy,@JsonKey(name: 'is_active', fromJson: asBool) bool isActive,@JsonKey(fromJson: _tagsFromJson) List<String> tags,@JsonKey(fromJson: _mapFromJson) Map<String, dynamic> attributes,@JsonKey(name: 'field_access', fromJson: _fieldAccessFromJson) ContactFieldAccess? fieldAccess,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt
});


$ContactFieldAccessCopyWith<$Res>? get fieldAccess;

}
/// @nodoc
class _$ContactCopyWithImpl<$Res>
    implements $ContactCopyWith<$Res> {
  _$ContactCopyWithImpl(this._self, this._then);

  final Contact _self;
  final $Res Function(Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = null,Object? fullName = freezed,Object? firstName = freezed,Object? lastName = freezed,Object? name = freezed,Object? phone = null,Object? email = freezed,Object? instagramHandle = freezed,Object? optedOutWhatsapp = null,Object? optedOutLegacy = null,Object? isActive = null,Object? tags = null,Object? attributes = null,Object? fieldAccess = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(Contact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,instagramHandle: freezed == instagramHandle ? _self.instagramHandle : instagramHandle // ignore: cast_nullable_to_non_nullable
as String?,optedOutWhatsapp: null == optedOutWhatsapp ? _self.optedOutWhatsapp : optedOutWhatsapp // ignore: cast_nullable_to_non_nullable
as bool,optedOutLegacy: null == optedOutLegacy ? _self.optedOutLegacy : optedOutLegacy // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,attributes: null == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,fieldAccess: freezed == fieldAccess ? _self.fieldAccess : fieldAccess // ignore: cast_nullable_to_non_nullable
as ContactFieldAccess?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactFieldAccessCopyWith<$Res>? get fieldAccess {
    if (_self.fieldAccess == null) {
    return null;
  }

  return $ContactFieldAccessCopyWith<$Res>(_self.fieldAccess!, (value) {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id, @JsonKey(name: 'tenant_id', fromJson: _stringFromJson)  String tenantId, @JsonKey(name: 'full_name')  String? fullName, @JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName,  String? name,  String phone,  String? email, @JsonKey(name: 'instagram_handle')  String? instagramHandle, @JsonKey(name: 'opted_out_whatsapp', fromJson: asBool)  bool optedOutWhatsapp, @JsonKey(name: 'opted_out', fromJson: asBool)  bool optedOutLegacy, @JsonKey(name: 'is_active', fromJson: asBool)  bool isActive, @JsonKey(fromJson: _tagsFromJson)  List<String> tags, @JsonKey(fromJson: _mapFromJson)  Map<String, dynamic> attributes, @JsonKey(name: 'field_access', fromJson: _fieldAccessFromJson)  ContactFieldAccess? fieldAccess, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.id,_that.tenantId,_that.fullName,_that.firstName,_that.lastName,_that.name,_that.phone,_that.email,_that.instagramHandle,_that.optedOutWhatsapp,_that.optedOutLegacy,_that.isActive,_that.tags,_that.attributes,_that.fieldAccess,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id, @JsonKey(name: 'tenant_id', fromJson: _stringFromJson)  String tenantId, @JsonKey(name: 'full_name')  String? fullName, @JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName,  String? name,  String phone,  String? email, @JsonKey(name: 'instagram_handle')  String? instagramHandle, @JsonKey(name: 'opted_out_whatsapp', fromJson: asBool)  bool optedOutWhatsapp, @JsonKey(name: 'opted_out', fromJson: asBool)  bool optedOutLegacy, @JsonKey(name: 'is_active', fromJson: asBool)  bool isActive, @JsonKey(fromJson: _tagsFromJson)  List<String> tags, @JsonKey(fromJson: _mapFromJson)  Map<String, dynamic> attributes, @JsonKey(name: 'field_access', fromJson: _fieldAccessFromJson)  ContactFieldAccess? fieldAccess, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Contact():
return $default(_that.id,_that.tenantId,_that.fullName,_that.firstName,_that.lastName,_that.name,_that.phone,_that.email,_that.instagramHandle,_that.optedOutWhatsapp,_that.optedOutLegacy,_that.isActive,_that.tags,_that.attributes,_that.fieldAccess,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _stringFromJson)  String id, @JsonKey(name: 'tenant_id', fromJson: _stringFromJson)  String tenantId, @JsonKey(name: 'full_name')  String? fullName, @JsonKey(name: 'first_name')  String? firstName, @JsonKey(name: 'last_name')  String? lastName,  String? name,  String phone,  String? email, @JsonKey(name: 'instagram_handle')  String? instagramHandle, @JsonKey(name: 'opted_out_whatsapp', fromJson: asBool)  bool optedOutWhatsapp, @JsonKey(name: 'opted_out', fromJson: asBool)  bool optedOutLegacy, @JsonKey(name: 'is_active', fromJson: asBool)  bool isActive, @JsonKey(fromJson: _tagsFromJson)  List<String> tags, @JsonKey(fromJson: _mapFromJson)  Map<String, dynamic> attributes, @JsonKey(name: 'field_access', fromJson: _fieldAccessFromJson)  ContactFieldAccess? fieldAccess, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.id,_that.tenantId,_that.fullName,_that.firstName,_that.lastName,_that.name,_that.phone,_that.email,_that.instagramHandle,_that.optedOutWhatsapp,_that.optedOutLegacy,_that.isActive,_that.tags,_that.attributes,_that.fieldAccess,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Contact extends Contact {
  const _Contact({@JsonKey(fromJson: _stringFromJson) required this.id, @JsonKey(name: 'tenant_id', fromJson: _stringFromJson) this.tenantId = '', @JsonKey(name: 'full_name') this.fullName, @JsonKey(name: 'first_name') this.firstName, @JsonKey(name: 'last_name') this.lastName, this.name, this.phone = '', this.email, @JsonKey(name: 'instagram_handle') this.instagramHandle, @JsonKey(name: 'opted_out_whatsapp', fromJson: asBool) this.optedOutWhatsapp = false, @JsonKey(name: 'opted_out', fromJson: asBool) this.optedOutLegacy = false, @JsonKey(name: 'is_active', fromJson: asBool) this.isActive = true, @JsonKey(fromJson: _tagsFromJson)  List<String> tags = const [], @JsonKey(fromJson: _mapFromJson)  Map<String, dynamic> attributes = const {}, @JsonKey(name: 'field_access', fromJson: _fieldAccessFromJson) this.fieldAccess, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt}): _tags = tags,_attributes = attributes,super._();
  factory _Contact.fromJson(Map<String, dynamic> json) => _$ContactFromJson(json);

@override@JsonKey(fromJson: _stringFromJson) final  String id;
@override@JsonKey(name: 'tenant_id', fromJson: _stringFromJson) final  String tenantId;
@override@JsonKey(name: 'full_name') final  String? fullName;
@override@JsonKey(name: 'first_name') final  String? firstName;
@override@JsonKey(name: 'last_name') final  String? lastName;
@override final  String? name;
@override@JsonKey() final  String phone;
@override final  String? email;
@override@JsonKey(name: 'instagram_handle') final  String? instagramHandle;
@override@JsonKey(name: 'opted_out_whatsapp', fromJson: asBool) final  bool optedOutWhatsapp;
@override@JsonKey(name: 'opted_out', fromJson: asBool) final  bool optedOutLegacy;
@override@JsonKey(name: 'is_active', fromJson: asBool) final  bool isActive;
 final  List<String> _tags;
@override@JsonKey(fromJson: _tagsFromJson) List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  Map<String, dynamic> _attributes;
@override@JsonKey(fromJson: _mapFromJson) Map<String, dynamic> get attributes {
  if (_attributes is EqualUnmodifiableMapView) return _attributes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_attributes);
}

@override@JsonKey(name: 'field_access', fromJson: _fieldAccessFromJson) final  ContactFieldAccess? fieldAccess;
@override@JsonKey(name: 'created_at') final  String? createdAt;
@override@JsonKey(name: 'updated_at') final  String? updatedAt;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Contact&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.instagramHandle, instagramHandle) || other.instagramHandle == instagramHandle)&&(identical(other.optedOutWhatsapp, optedOutWhatsapp) || other.optedOutWhatsapp == optedOutWhatsapp)&&(identical(other.optedOutLegacy, optedOutLegacy) || other.optedOutLegacy == optedOutLegacy)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.attributes, _attributes)&&(identical(other.fieldAccess, fieldAccess) || other.fieldAccess == fieldAccess)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tenantId,fullName,firstName,lastName,name,phone,email,instagramHandle,optedOutWhatsapp,optedOutLegacy,isActive,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_attributes),fieldAccess,createdAt,updatedAt);
}

@override
String toString() {
    return 'Contact(id: $id, tenantId: $tenantId, fullName: $fullName, firstName: $firstName, lastName: $lastName, name: $name, phone: $phone, email: $email, instagramHandle: $instagramHandle, optedOutWhatsapp: $optedOutWhatsapp, optedOutLegacy: $optedOutLegacy, isActive: $isActive, tags: $tags, attributes: $attributes, fieldAccess: $fieldAccess, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ContactCopyWith<$Res> implements $ContactCopyWith<$Res> {
  factory _$ContactCopyWith(_Contact value, $Res Function(_Contact) _then) = __$ContactCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id,@JsonKey(name: 'tenant_id', fromJson: _stringFromJson) String tenantId,@JsonKey(name: 'full_name') String? fullName,@JsonKey(name: 'first_name') String? firstName,@JsonKey(name: 'last_name') String? lastName, String? name, String phone, String? email,@JsonKey(name: 'instagram_handle') String? instagramHandle,@JsonKey(name: 'opted_out_whatsapp', fromJson: asBool) bool optedOutWhatsapp,@JsonKey(name: 'opted_out', fromJson: asBool) bool optedOutLegacy,@JsonKey(name: 'is_active', fromJson: asBool) bool isActive,@JsonKey(fromJson: _tagsFromJson) List<String> tags,@JsonKey(fromJson: _mapFromJson) Map<String, dynamic> attributes,@JsonKey(name: 'field_access', fromJson: _fieldAccessFromJson) ContactFieldAccess? fieldAccess,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt
});


@override $ContactFieldAccessCopyWith<$Res>? get fieldAccess;

}
/// @nodoc
class __$ContactCopyWithImpl<$Res>
    implements _$ContactCopyWith<$Res> {
  __$ContactCopyWithImpl(this._self, this._then);

  final _Contact _self;
  final $Res Function(_Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = null,Object? fullName = freezed,Object? firstName = freezed,Object? lastName = freezed,Object? name = freezed,Object? phone = null,Object? email = freezed,Object? instagramHandle = freezed,Object? optedOutWhatsapp = null,Object? optedOutLegacy = null,Object? isActive = null,Object? tags = null,Object? attributes = null,Object? fieldAccess = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_Contact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,instagramHandle: freezed == instagramHandle ? _self.instagramHandle : instagramHandle // ignore: cast_nullable_to_non_nullable
as String?,optedOutWhatsapp: null == optedOutWhatsapp ? _self.optedOutWhatsapp : optedOutWhatsapp // ignore: cast_nullable_to_non_nullable
as bool,optedOutLegacy: null == optedOutLegacy ? _self.optedOutLegacy : optedOutLegacy // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,attributes: null == attributes ? _self._attributes : attributes // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,fieldAccess: freezed == fieldAccess ? _self.fieldAccess : fieldAccess // ignore: cast_nullable_to_non_nullable
as ContactFieldAccess?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactFieldAccessCopyWith<$Res>? get fieldAccess {
    if (_self.fieldAccess == null) {
    return null;
  }

  return $ContactFieldAccessCopyWith<$Res>(_self.fieldAccess!, (value) {
    return _then(_self.copyWith(fieldAccess: value));
  });
}
}


/// @nodoc
mixin _$ContactsPagedResponse {

 List<Contact> get contacts; int get total; int get limit; int get offset;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactsPagedResponse&&const DeepCollectionEquality().equals(other.contacts, _this.contacts)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.offset, _this.offset) || other.offset == _this.offset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContactsPagedResponse;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.contacts),_this.total,_this.limit,_this.offset);
}

@override
String toString() {
  final _this = this as ContactsPagedResponse;
  return 'ContactsPagedResponse(contacts: ${_this.contacts}, total: ${_this.total}, limit: ${_this.limit}, offset: ${_this.offset})';
}


}

/// @nodoc
abstract mixin class $ContactsPagedResponseCopyWith<$Res>  {
  factory $ContactsPagedResponseCopyWith(ContactsPagedResponse value, $Res Function(ContactsPagedResponse) _then) = _$ContactsPagedResponseCopyWithImpl;
@useResult
$Res call({
 List<Contact> contacts, int total, int limit, int offset
});




}
/// @nodoc
class _$ContactsPagedResponseCopyWithImpl<$Res>
    implements $ContactsPagedResponseCopyWith<$Res> {
  _$ContactsPagedResponseCopyWithImpl(this._self, this._then);

  final ContactsPagedResponse _self;
  final $Res Function(ContactsPagedResponse) _then;

/// Create a copy of ContactsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contacts = null,Object? total = null,Object? limit = null,Object? offset = null,}) {
  return _then(ContactsPagedResponse(
contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<Contact>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Contact> contacts,  int total,  int limit,  int offset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactsPagedResponse() when $default != null:
return $default(_that.contacts,_that.total,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Contact> contacts,  int total,  int limit,  int offset)  $default,) {final _that = this;
switch (_that) {
case _ContactsPagedResponse():
return $default(_that.contacts,_that.total,_that.limit,_that.offset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Contact> contacts,  int total,  int limit,  int offset)?  $default,) {final _that = this;
switch (_that) {
case _ContactsPagedResponse() when $default != null:
return $default(_that.contacts,_that.total,_that.limit,_that.offset);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContactsPagedResponse implements ContactsPagedResponse {
  const _ContactsPagedResponse({ List<Contact> contacts = const [], this.total = 0, this.limit = 15, this.offset = 0}): _contacts = contacts;
  factory _ContactsPagedResponse.fromJson(Map<String, dynamic> json) => _$ContactsPagedResponseFromJson(json);

 final  List<Contact> _contacts;
@override@JsonKey() List<Contact> get contacts {
  if (_contacts is EqualUnmodifiableListView) return _contacts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contacts);
}

@override@JsonKey() final  int total;
@override@JsonKey() final  int limit;
@override@JsonKey() final  int offset;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactsPagedResponse&&const DeepCollectionEquality().equals(other.contacts, _contacts)&&(identical(other.total, total) || other.total == total)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.offset, offset) || other.offset == offset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_contacts),total,limit,offset);
}

@override
String toString() {
    return 'ContactsPagedResponse(contacts: $contacts, total: $total, limit: $limit, offset: $offset)';
}


}

/// @nodoc
abstract mixin class _$ContactsPagedResponseCopyWith<$Res> implements $ContactsPagedResponseCopyWith<$Res> {
  factory _$ContactsPagedResponseCopyWith(_ContactsPagedResponse value, $Res Function(_ContactsPagedResponse) _then) = __$ContactsPagedResponseCopyWithImpl;
@override @useResult
$Res call({
 List<Contact> contacts, int total, int limit, int offset
});




}
/// @nodoc
class __$ContactsPagedResponseCopyWithImpl<$Res>
    implements _$ContactsPagedResponseCopyWith<$Res> {
  __$ContactsPagedResponseCopyWithImpl(this._self, this._then);

  final _ContactsPagedResponse _self;
  final $Res Function(_ContactsPagedResponse) _then;

/// Create a copy of ContactsPagedResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contacts = null,Object? total = null,Object? limit = null,Object? offset = null,}) {
  return _then(_ContactsPagedResponse(
contacts: null == contacts ? _self._contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<Contact>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
