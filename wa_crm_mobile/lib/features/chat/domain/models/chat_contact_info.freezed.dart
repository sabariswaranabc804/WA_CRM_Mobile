// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_contact_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InboxTagOption {

@JsonKey(fromJson: _stringFromJson) String get id; String get name; String? get color;
/// Create a copy of InboxTagOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InboxTagOptionCopyWith<InboxTagOption> get copyWith => _$InboxTagOptionCopyWithImpl<InboxTagOption>(this as InboxTagOption, _$identity);

  /// Serializes this InboxTagOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InboxTagOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InboxTagOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.color, _this.color) || other.color == _this.color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InboxTagOption;
  return Object.hash(runtimeType,_this.id,_this.name,_this.color);
}

@override
String toString() {
  final _this = this as InboxTagOption;
  return 'InboxTagOption(id: ${_this.id}, name: ${_this.name}, color: ${_this.color})';
}


}

/// @nodoc
abstract mixin class $InboxTagOptionCopyWith<$Res>  {
  factory $InboxTagOptionCopyWith(InboxTagOption value, $Res Function(InboxTagOption) _then) = _$InboxTagOptionCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id, String name, String? color
});




}
/// @nodoc
class _$InboxTagOptionCopyWithImpl<$Res>
    implements $InboxTagOptionCopyWith<$Res> {
  _$InboxTagOptionCopyWithImpl(this._self, this._then);

  final InboxTagOption _self;
  final $Res Function(InboxTagOption) _then;

/// Create a copy of InboxTagOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? color = freezed,}) {
  return _then(InboxTagOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InboxTagOption].
extension InboxTagOptionPatterns on InboxTagOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InboxTagOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InboxTagOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InboxTagOption value)  $default,){
final _that = this;
switch (_that) {
case _InboxTagOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InboxTagOption value)?  $default,){
final _that = this;
switch (_that) {
case _InboxTagOption() when $default != null:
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
case _InboxTagOption() when $default != null:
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
case _InboxTagOption():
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
case _InboxTagOption() when $default != null:
return $default(_that.id,_that.name,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InboxTagOption implements InboxTagOption {
  const _InboxTagOption({@JsonKey(fromJson: _stringFromJson) this.id = '', this.name = '', this.color});
  factory _InboxTagOption.fromJson(Map<String, dynamic> json) => _$InboxTagOptionFromJson(json);

@override@JsonKey(fromJson: _stringFromJson) final  String id;
@override@JsonKey() final  String name;
@override final  String? color;

/// Create a copy of InboxTagOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InboxTagOptionCopyWith<_InboxTagOption> get copyWith => __$InboxTagOptionCopyWithImpl<_InboxTagOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InboxTagOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InboxTagOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,color);
}

@override
String toString() {
    return 'InboxTagOption(id: $id, name: $name, color: $color)';
}


}

/// @nodoc
abstract mixin class _$InboxTagOptionCopyWith<$Res> implements $InboxTagOptionCopyWith<$Res> {
  factory _$InboxTagOptionCopyWith(_InboxTagOption value, $Res Function(_InboxTagOption) _then) = __$InboxTagOptionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id, String name, String? color
});




}
/// @nodoc
class __$InboxTagOptionCopyWithImpl<$Res>
    implements _$InboxTagOptionCopyWith<$Res> {
  __$InboxTagOptionCopyWithImpl(this._self, this._then);

  final _InboxTagOption _self;
  final $Res Function(_InboxTagOption) _then;

/// Create a copy of InboxTagOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? color = freezed,}) {
  return _then(_InboxTagOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ChatContactInfo {

@JsonKey(fromJson: _stringFromJson) String get id;@JsonKey(name: 'full_name') String? get fullName; String? get name; String? get phone; String? get email;@JsonKey(fromJson: _tagsFromJson) List<String> get tags;
/// Create a copy of ChatContactInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatContactInfoCopyWith<ChatContactInfo> get copyWith => _$ChatContactInfoCopyWithImpl<ChatContactInfo>(this as ChatContactInfo, _$identity);

  /// Serializes this ChatContactInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatContactInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatContactInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatContactInfo;
  return Object.hash(runtimeType,_this.id,_this.fullName,_this.name,_this.phone,_this.email,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as ChatContactInfo;
  return 'ChatContactInfo(id: ${_this.id}, fullName: ${_this.fullName}, name: ${_this.name}, phone: ${_this.phone}, email: ${_this.email}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $ChatContactInfoCopyWith<$Res>  {
  factory $ChatContactInfoCopyWith(ChatContactInfo value, $Res Function(ChatContactInfo) _then) = _$ChatContactInfoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id,@JsonKey(name: 'full_name') String? fullName, String? name, String? phone, String? email,@JsonKey(fromJson: _tagsFromJson) List<String> tags
});




}
/// @nodoc
class _$ChatContactInfoCopyWithImpl<$Res>
    implements $ChatContactInfoCopyWith<$Res> {
  _$ChatContactInfoCopyWithImpl(this._self, this._then);

  final ChatContactInfo _self;
  final $Res Function(ChatContactInfo) _then;

/// Create a copy of ChatContactInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullName = freezed,Object? name = freezed,Object? phone = freezed,Object? email = freezed,Object? tags = null,}) {
  return _then(ChatContactInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatContactInfo].
extension ChatContactInfoPatterns on ChatContactInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatContactInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatContactInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatContactInfo value)  $default,){
final _that = this;
switch (_that) {
case _ChatContactInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatContactInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ChatContactInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id, @JsonKey(name: 'full_name')  String? fullName,  String? name,  String? phone,  String? email, @JsonKey(fromJson: _tagsFromJson)  List<String> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatContactInfo() when $default != null:
return $default(_that.id,_that.fullName,_that.name,_that.phone,_that.email,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id, @JsonKey(name: 'full_name')  String? fullName,  String? name,  String? phone,  String? email, @JsonKey(fromJson: _tagsFromJson)  List<String> tags)  $default,) {final _that = this;
switch (_that) {
case _ChatContactInfo():
return $default(_that.id,_that.fullName,_that.name,_that.phone,_that.email,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _stringFromJson)  String id, @JsonKey(name: 'full_name')  String? fullName,  String? name,  String? phone,  String? email, @JsonKey(fromJson: _tagsFromJson)  List<String> tags)?  $default,) {final _that = this;
switch (_that) {
case _ChatContactInfo() when $default != null:
return $default(_that.id,_that.fullName,_that.name,_that.phone,_that.email,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatContactInfo implements ChatContactInfo {
  const _ChatContactInfo({@JsonKey(fromJson: _stringFromJson) this.id = '', @JsonKey(name: 'full_name') this.fullName, this.name, this.phone, this.email, @JsonKey(fromJson: _tagsFromJson)  List<String> tags = const []}): _tags = tags;
  factory _ChatContactInfo.fromJson(Map<String, dynamic> json) => _$ChatContactInfoFromJson(json);

@override@JsonKey(fromJson: _stringFromJson) final  String id;
@override@JsonKey(name: 'full_name') final  String? fullName;
@override final  String? name;
@override final  String? phone;
@override final  String? email;
 final  List<String> _tags;
@override@JsonKey(fromJson: _tagsFromJson) List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of ChatContactInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatContactInfoCopyWith<_ChatContactInfo> get copyWith => __$ChatContactInfoCopyWithImpl<_ChatContactInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatContactInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatContactInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,fullName,name,phone,email,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'ChatContactInfo(id: $id, fullName: $fullName, name: $name, phone: $phone, email: $email, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$ChatContactInfoCopyWith<$Res> implements $ChatContactInfoCopyWith<$Res> {
  factory _$ChatContactInfoCopyWith(_ChatContactInfo value, $Res Function(_ChatContactInfo) _then) = __$ChatContactInfoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id,@JsonKey(name: 'full_name') String? fullName, String? name, String? phone, String? email,@JsonKey(fromJson: _tagsFromJson) List<String> tags
});




}
/// @nodoc
class __$ChatContactInfoCopyWithImpl<$Res>
    implements _$ChatContactInfoCopyWith<$Res> {
  __$ChatContactInfoCopyWithImpl(this._self, this._then);

  final _ChatContactInfo _self;
  final $Res Function(_ChatContactInfo) _then;

/// Create a copy of ChatContactInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullName = freezed,Object? name = freezed,Object? phone = freezed,Object? email = freezed,Object? tags = null,}) {
  return _then(_ChatContactInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
