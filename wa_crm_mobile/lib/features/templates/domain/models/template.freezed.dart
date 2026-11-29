// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'template.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TemplateComponent {

 String get type; String? get format; String? get text; dynamic get buttons;
/// Create a copy of TemplateComponent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplateComponentCopyWith<TemplateComponent> get copyWith => _$TemplateComponentCopyWithImpl<TemplateComponent>(this as TemplateComponent, _$identity);

  /// Serializes this TemplateComponent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TemplateComponent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplateComponent&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.text, _this.text) || other.text == _this.text)&&const DeepCollectionEquality().equals(other.buttons, _this.buttons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TemplateComponent;
  return Object.hash(runtimeType,_this.type,_this.format,_this.text,const DeepCollectionEquality().hash(_this.buttons));
}

@override
String toString() {
  final _this = this as TemplateComponent;
  return 'TemplateComponent(type: ${_this.type}, format: ${_this.format}, text: ${_this.text}, buttons: ${_this.buttons})';
}


}

/// @nodoc
abstract mixin class $TemplateComponentCopyWith<$Res>  {
  factory $TemplateComponentCopyWith(TemplateComponent value, $Res Function(TemplateComponent) _then) = _$TemplateComponentCopyWithImpl;
@useResult
$Res call({
 String type, String? format, String? text, dynamic buttons
});




}
/// @nodoc
class _$TemplateComponentCopyWithImpl<$Res>
    implements $TemplateComponentCopyWith<$Res> {
  _$TemplateComponentCopyWithImpl(this._self, this._then);

  final TemplateComponent _self;
  final $Res Function(TemplateComponent) _then;

/// Create a copy of TemplateComponent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? format = freezed,Object? text = freezed,Object? buttons = freezed,}) {
  return _then(TemplateComponent(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,buttons: freezed == buttons ? _self.buttons : buttons // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [TemplateComponent].
extension TemplateComponentPatterns on TemplateComponent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplateComponent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplateComponent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplateComponent value)  $default,){
final _that = this;
switch (_that) {
case _TemplateComponent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplateComponent value)?  $default,){
final _that = this;
switch (_that) {
case _TemplateComponent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String? format,  String? text,  dynamic buttons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplateComponent() when $default != null:
return $default(_that.type,_that.format,_that.text,_that.buttons);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String? format,  String? text,  dynamic buttons)  $default,) {final _that = this;
switch (_that) {
case _TemplateComponent():
return $default(_that.type,_that.format,_that.text,_that.buttons);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String? format,  String? text,  dynamic buttons)?  $default,) {final _that = this;
switch (_that) {
case _TemplateComponent() when $default != null:
return $default(_that.type,_that.format,_that.text,_that.buttons);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TemplateComponent implements TemplateComponent {
  const _TemplateComponent({required this.type, this.format, this.text, this.buttons});
  factory _TemplateComponent.fromJson(Map<String, dynamic> json) => _$TemplateComponentFromJson(json);

@override final  String type;
@override final  String? format;
@override final  String? text;
@override final  dynamic buttons;

/// Create a copy of TemplateComponent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplateComponentCopyWith<_TemplateComponent> get copyWith => __$TemplateComponentCopyWithImpl<_TemplateComponent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplateComponentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplateComponent&&(identical(other.type, type) || other.type == type)&&(identical(other.format, format) || other.format == format)&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.buttons, buttons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,format,text,const DeepCollectionEquality().hash(buttons));
}

@override
String toString() {
    return 'TemplateComponent(type: $type, format: $format, text: $text, buttons: $buttons)';
}


}

/// @nodoc
abstract mixin class _$TemplateComponentCopyWith<$Res> implements $TemplateComponentCopyWith<$Res> {
  factory _$TemplateComponentCopyWith(_TemplateComponent value, $Res Function(_TemplateComponent) _then) = __$TemplateComponentCopyWithImpl;
@override @useResult
$Res call({
 String type, String? format, String? text, dynamic buttons
});




}
/// @nodoc
class __$TemplateComponentCopyWithImpl<$Res>
    implements _$TemplateComponentCopyWith<$Res> {
  __$TemplateComponentCopyWithImpl(this._self, this._then);

  final _TemplateComponent _self;
  final $Res Function(_TemplateComponent) _then;

/// Create a copy of TemplateComponent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? format = freezed,Object? text = freezed,Object? buttons = freezed,}) {
  return _then(_TemplateComponent(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,format: freezed == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,buttons: freezed == buttons ? _self.buttons : buttons // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}


/// @nodoc
mixin _$MessageTemplate {

@JsonKey(fromJson: asInt) int get id; String get name; String get category; String get language; String get status; List<TemplateComponent> get components;@JsonKey(name: 'created_at') String? get createdAt;
/// Create a copy of MessageTemplate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageTemplateCopyWith<MessageTemplate> get copyWith => _$MessageTemplateCopyWithImpl<MessageTemplate>(this as MessageTemplate, _$identity);

  /// Serializes this MessageTemplate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MessageTemplate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageTemplate&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.components, _this.components)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MessageTemplate;
  return Object.hash(runtimeType,_this.id,_this.name,_this.category,_this.language,_this.status,const DeepCollectionEquality().hash(_this.components),_this.createdAt);
}

@override
String toString() {
  final _this = this as MessageTemplate;
  return 'MessageTemplate(id: ${_this.id}, name: ${_this.name}, category: ${_this.category}, language: ${_this.language}, status: ${_this.status}, components: ${_this.components}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $MessageTemplateCopyWith<$Res>  {
  factory $MessageTemplateCopyWith(MessageTemplate value, $Res Function(MessageTemplate) _then) = _$MessageTemplateCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: asInt) int id, String name, String category, String language, String status, List<TemplateComponent> components,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class _$MessageTemplateCopyWithImpl<$Res>
    implements $MessageTemplateCopyWith<$Res> {
  _$MessageTemplateCopyWithImpl(this._self, this._then);

  final MessageTemplate _self;
  final $Res Function(MessageTemplate) _then;

/// Create a copy of MessageTemplate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? category = null,Object? language = null,Object? status = null,Object? components = null,Object? createdAt = freezed,}) {
  return _then(MessageTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,components: null == components ? _self.components : components // ignore: cast_nullable_to_non_nullable
as List<TemplateComponent>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageTemplate].
extension MessageTemplatePatterns on MessageTemplate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageTemplate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageTemplate value)  $default,){
final _that = this;
switch (_that) {
case _MessageTemplate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageTemplate value)?  $default,){
final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id,  String name,  String category,  String language,  String status,  List<TemplateComponent> components, @JsonKey(name: 'created_at')  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.language,_that.status,_that.components,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id,  String name,  String category,  String language,  String status,  List<TemplateComponent> components, @JsonKey(name: 'created_at')  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _MessageTemplate():
return $default(_that.id,_that.name,_that.category,_that.language,_that.status,_that.components,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: asInt)  int id,  String name,  String category,  String language,  String status,  List<TemplateComponent> components, @JsonKey(name: 'created_at')  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.language,_that.status,_that.components,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessageTemplate extends MessageTemplate {
  const _MessageTemplate({@JsonKey(fromJson: asInt) required this.id, required this.name, this.category = 'UTILITY', this.language = 'en', this.status = 'APPROVED',  List<TemplateComponent> components = const [], @JsonKey(name: 'created_at') this.createdAt}): _components = components,super._();
  factory _MessageTemplate.fromJson(Map<String, dynamic> json) => _$MessageTemplateFromJson(json);

@override@JsonKey(fromJson: asInt) final  int id;
@override final  String name;
@override@JsonKey() final  String category;
@override@JsonKey() final  String language;
@override@JsonKey() final  String status;
 final  List<TemplateComponent> _components;
@override@JsonKey() List<TemplateComponent> get components {
  if (_components is EqualUnmodifiableListView) return _components;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_components);
}

@override@JsonKey(name: 'created_at') final  String? createdAt;

/// Create a copy of MessageTemplate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageTemplateCopyWith<_MessageTemplate> get copyWith => __$MessageTemplateCopyWithImpl<_MessageTemplate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageTemplateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageTemplate&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.language, language) || other.language == language)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.components, _components)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,category,language,status,const DeepCollectionEquality().hash(_components),createdAt);
}

@override
String toString() {
    return 'MessageTemplate(id: $id, name: $name, category: $category, language: $language, status: $status, components: $components, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MessageTemplateCopyWith<$Res> implements $MessageTemplateCopyWith<$Res> {
  factory _$MessageTemplateCopyWith(_MessageTemplate value, $Res Function(_MessageTemplate) _then) = __$MessageTemplateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: asInt) int id, String name, String category, String language, String status, List<TemplateComponent> components,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class __$MessageTemplateCopyWithImpl<$Res>
    implements _$MessageTemplateCopyWith<$Res> {
  __$MessageTemplateCopyWithImpl(this._self, this._then);

  final _MessageTemplate _self;
  final $Res Function(_MessageTemplate) _then;

/// Create a copy of MessageTemplate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? category = null,Object? language = null,Object? status = null,Object? components = null,Object? createdAt = freezed,}) {
  return _then(_MessageTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,components: null == components ? _self._components : components // ignore: cast_nullable_to_non_nullable
as List<TemplateComponent>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
