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
mixin _$TemplateVariable {

 String get name; String get type; String? get sample;
/// Create a copy of TemplateVariable
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplateVariableCopyWith<TemplateVariable> get copyWith => _$TemplateVariableCopyWithImpl<TemplateVariable>(this as TemplateVariable, _$identity);

  /// Serializes this TemplateVariable to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TemplateVariable;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplateVariable&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.sample, _this.sample) || other.sample == _this.sample));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TemplateVariable;
  return Object.hash(runtimeType,_this.name,_this.type,_this.sample);
}

@override
String toString() {
  final _this = this as TemplateVariable;
  return 'TemplateVariable(name: ${_this.name}, type: ${_this.type}, sample: ${_this.sample})';
}


}

/// @nodoc
abstract mixin class $TemplateVariableCopyWith<$Res>  {
  factory $TemplateVariableCopyWith(TemplateVariable value, $Res Function(TemplateVariable) _then) = _$TemplateVariableCopyWithImpl;
@useResult
$Res call({
 String name, String type, String? sample
});




}
/// @nodoc
class _$TemplateVariableCopyWithImpl<$Res>
    implements $TemplateVariableCopyWith<$Res> {
  _$TemplateVariableCopyWithImpl(this._self, this._then);

  final TemplateVariable _self;
  final $Res Function(TemplateVariable) _then;

/// Create a copy of TemplateVariable
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? type = null,Object? sample = freezed,}) {
  return _then(TemplateVariable(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,sample: freezed == sample ? _self.sample : sample // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TemplateVariable].
extension TemplateVariablePatterns on TemplateVariable {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplateVariable value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplateVariable() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplateVariable value)  $default,){
final _that = this;
switch (_that) {
case _TemplateVariable():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplateVariable value)?  $default,){
final _that = this;
switch (_that) {
case _TemplateVariable() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String type,  String? sample)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplateVariable() when $default != null:
return $default(_that.name,_that.type,_that.sample);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String type,  String? sample)  $default,) {final _that = this;
switch (_that) {
case _TemplateVariable():
return $default(_that.name,_that.type,_that.sample);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String type,  String? sample)?  $default,) {final _that = this;
switch (_that) {
case _TemplateVariable() when $default != null:
return $default(_that.name,_that.type,_that.sample);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TemplateVariable implements TemplateVariable {
  const _TemplateVariable({this.name = '', this.type = 'text', this.sample});
  factory _TemplateVariable.fromJson(Map<String, dynamic> json) => _$TemplateVariableFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey() final  String type;
@override final  String? sample;

/// Create a copy of TemplateVariable
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplateVariableCopyWith<_TemplateVariable> get copyWith => __$TemplateVariableCopyWithImpl<_TemplateVariable>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplateVariableToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplateVariable&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.sample, sample) || other.sample == sample));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,type,sample);
}

@override
String toString() {
    return 'TemplateVariable(name: $name, type: $type, sample: $sample)';
}


}

/// @nodoc
abstract mixin class _$TemplateVariableCopyWith<$Res> implements $TemplateVariableCopyWith<$Res> {
  factory _$TemplateVariableCopyWith(_TemplateVariable value, $Res Function(_TemplateVariable) _then) = __$TemplateVariableCopyWithImpl;
@override @useResult
$Res call({
 String name, String type, String? sample
});




}
/// @nodoc
class __$TemplateVariableCopyWithImpl<$Res>
    implements _$TemplateVariableCopyWith<$Res> {
  __$TemplateVariableCopyWithImpl(this._self, this._then);

  final _TemplateVariable _self;
  final $Res Function(_TemplateVariable) _then;

/// Create a copy of TemplateVariable
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? type = null,Object? sample = freezed,}) {
  return _then(_TemplateVariable(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,sample: freezed == sample ? _self.sample : sample // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TemplateButton {

 String get type; String get text; String? get url;@JsonKey(name: 'url_example') String? get urlExample;@JsonKey(name: 'phone_number') String? get phoneNumber; String? get example;@JsonKey(name: 'flow_id', fromJson: asStringOrNull) String? get flowId;@JsonKey(name: 'flow_action') String? get flowAction;@JsonKey(name: 'navigate_screen') String? get navigateScreen;@JsonKey(name: 'flow_external_id', fromJson: asStringOrNull) String? get flowExternalId;
/// Create a copy of TemplateButton
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplateButtonCopyWith<TemplateButton> get copyWith => _$TemplateButtonCopyWithImpl<TemplateButton>(this as TemplateButton, _$identity);

  /// Serializes this TemplateButton to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TemplateButton;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplateButton&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.urlExample, _this.urlExample) || other.urlExample == _this.urlExample)&&(identical(other.phoneNumber, _this.phoneNumber) || other.phoneNumber == _this.phoneNumber)&&(identical(other.example, _this.example) || other.example == _this.example)&&(identical(other.flowId, _this.flowId) || other.flowId == _this.flowId)&&(identical(other.flowAction, _this.flowAction) || other.flowAction == _this.flowAction)&&(identical(other.navigateScreen, _this.navigateScreen) || other.navigateScreen == _this.navigateScreen)&&(identical(other.flowExternalId, _this.flowExternalId) || other.flowExternalId == _this.flowExternalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TemplateButton;
  return Object.hash(runtimeType,_this.type,_this.text,_this.url,_this.urlExample,_this.phoneNumber,_this.example,_this.flowId,_this.flowAction,_this.navigateScreen,_this.flowExternalId);
}

@override
String toString() {
  final _this = this as TemplateButton;
  return 'TemplateButton(type: ${_this.type}, text: ${_this.text}, url: ${_this.url}, urlExample: ${_this.urlExample}, phoneNumber: ${_this.phoneNumber}, example: ${_this.example}, flowId: ${_this.flowId}, flowAction: ${_this.flowAction}, navigateScreen: ${_this.navigateScreen}, flowExternalId: ${_this.flowExternalId})';
}


}

/// @nodoc
abstract mixin class $TemplateButtonCopyWith<$Res>  {
  factory $TemplateButtonCopyWith(TemplateButton value, $Res Function(TemplateButton) _then) = _$TemplateButtonCopyWithImpl;
@useResult
$Res call({
 String type, String text, String? url,@JsonKey(name: 'url_example') String? urlExample,@JsonKey(name: 'phone_number') String? phoneNumber, String? example,@JsonKey(name: 'flow_id', fromJson: asStringOrNull) String? flowId,@JsonKey(name: 'flow_action') String? flowAction,@JsonKey(name: 'navigate_screen') String? navigateScreen,@JsonKey(name: 'flow_external_id', fromJson: asStringOrNull) String? flowExternalId
});




}
/// @nodoc
class _$TemplateButtonCopyWithImpl<$Res>
    implements $TemplateButtonCopyWith<$Res> {
  _$TemplateButtonCopyWithImpl(this._self, this._then);

  final TemplateButton _self;
  final $Res Function(TemplateButton) _then;

/// Create a copy of TemplateButton
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? text = null,Object? url = freezed,Object? urlExample = freezed,Object? phoneNumber = freezed,Object? example = freezed,Object? flowId = freezed,Object? flowAction = freezed,Object? navigateScreen = freezed,Object? flowExternalId = freezed,}) {
  return _then(TemplateButton(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,urlExample: freezed == urlExample ? _self.urlExample : urlExample // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,example: freezed == example ? _self.example : example // ignore: cast_nullable_to_non_nullable
as String?,flowId: freezed == flowId ? _self.flowId : flowId // ignore: cast_nullable_to_non_nullable
as String?,flowAction: freezed == flowAction ? _self.flowAction : flowAction // ignore: cast_nullable_to_non_nullable
as String?,navigateScreen: freezed == navigateScreen ? _self.navigateScreen : navigateScreen // ignore: cast_nullable_to_non_nullable
as String?,flowExternalId: freezed == flowExternalId ? _self.flowExternalId : flowExternalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TemplateButton].
extension TemplateButtonPatterns on TemplateButton {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplateButton value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplateButton() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplateButton value)  $default,){
final _that = this;
switch (_that) {
case _TemplateButton():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplateButton value)?  $default,){
final _that = this;
switch (_that) {
case _TemplateButton() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String text,  String? url, @JsonKey(name: 'url_example')  String? urlExample, @JsonKey(name: 'phone_number')  String? phoneNumber,  String? example, @JsonKey(name: 'flow_id', fromJson: asStringOrNull)  String? flowId, @JsonKey(name: 'flow_action')  String? flowAction, @JsonKey(name: 'navigate_screen')  String? navigateScreen, @JsonKey(name: 'flow_external_id', fromJson: asStringOrNull)  String? flowExternalId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplateButton() when $default != null:
return $default(_that.type,_that.text,_that.url,_that.urlExample,_that.phoneNumber,_that.example,_that.flowId,_that.flowAction,_that.navigateScreen,_that.flowExternalId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String text,  String? url, @JsonKey(name: 'url_example')  String? urlExample, @JsonKey(name: 'phone_number')  String? phoneNumber,  String? example, @JsonKey(name: 'flow_id', fromJson: asStringOrNull)  String? flowId, @JsonKey(name: 'flow_action')  String? flowAction, @JsonKey(name: 'navigate_screen')  String? navigateScreen, @JsonKey(name: 'flow_external_id', fromJson: asStringOrNull)  String? flowExternalId)  $default,) {final _that = this;
switch (_that) {
case _TemplateButton():
return $default(_that.type,_that.text,_that.url,_that.urlExample,_that.phoneNumber,_that.example,_that.flowId,_that.flowAction,_that.navigateScreen,_that.flowExternalId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String text,  String? url, @JsonKey(name: 'url_example')  String? urlExample, @JsonKey(name: 'phone_number')  String? phoneNumber,  String? example, @JsonKey(name: 'flow_id', fromJson: asStringOrNull)  String? flowId, @JsonKey(name: 'flow_action')  String? flowAction, @JsonKey(name: 'navigate_screen')  String? navigateScreen, @JsonKey(name: 'flow_external_id', fromJson: asStringOrNull)  String? flowExternalId)?  $default,) {final _that = this;
switch (_that) {
case _TemplateButton() when $default != null:
return $default(_that.type,_that.text,_that.url,_that.urlExample,_that.phoneNumber,_that.example,_that.flowId,_that.flowAction,_that.navigateScreen,_that.flowExternalId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TemplateButton extends TemplateButton {
  const _TemplateButton({this.type = 'QUICK_REPLY', this.text = '', this.url, @JsonKey(name: 'url_example') this.urlExample, @JsonKey(name: 'phone_number') this.phoneNumber, this.example, @JsonKey(name: 'flow_id', fromJson: asStringOrNull) this.flowId, @JsonKey(name: 'flow_action') this.flowAction, @JsonKey(name: 'navigate_screen') this.navigateScreen, @JsonKey(name: 'flow_external_id', fromJson: asStringOrNull) this.flowExternalId}): super._();
  factory _TemplateButton.fromJson(Map<String, dynamic> json) => _$TemplateButtonFromJson(json);

@override@JsonKey() final  String type;
@override@JsonKey() final  String text;
@override final  String? url;
@override@JsonKey(name: 'url_example') final  String? urlExample;
@override@JsonKey(name: 'phone_number') final  String? phoneNumber;
@override final  String? example;
@override@JsonKey(name: 'flow_id', fromJson: asStringOrNull) final  String? flowId;
@override@JsonKey(name: 'flow_action') final  String? flowAction;
@override@JsonKey(name: 'navigate_screen') final  String? navigateScreen;
@override@JsonKey(name: 'flow_external_id', fromJson: asStringOrNull) final  String? flowExternalId;

/// Create a copy of TemplateButton
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplateButtonCopyWith<_TemplateButton> get copyWith => __$TemplateButtonCopyWithImpl<_TemplateButton>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplateButtonToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplateButton&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.url, url) || other.url == url)&&(identical(other.urlExample, urlExample) || other.urlExample == urlExample)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.example, example) || other.example == example)&&(identical(other.flowId, flowId) || other.flowId == flowId)&&(identical(other.flowAction, flowAction) || other.flowAction == flowAction)&&(identical(other.navigateScreen, navigateScreen) || other.navigateScreen == navigateScreen)&&(identical(other.flowExternalId, flowExternalId) || other.flowExternalId == flowExternalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,text,url,urlExample,phoneNumber,example,flowId,flowAction,navigateScreen,flowExternalId);
}

@override
String toString() {
    return 'TemplateButton(type: $type, text: $text, url: $url, urlExample: $urlExample, phoneNumber: $phoneNumber, example: $example, flowId: $flowId, flowAction: $flowAction, navigateScreen: $navigateScreen, flowExternalId: $flowExternalId)';
}


}

/// @nodoc
abstract mixin class _$TemplateButtonCopyWith<$Res> implements $TemplateButtonCopyWith<$Res> {
  factory _$TemplateButtonCopyWith(_TemplateButton value, $Res Function(_TemplateButton) _then) = __$TemplateButtonCopyWithImpl;
@override @useResult
$Res call({
 String type, String text, String? url,@JsonKey(name: 'url_example') String? urlExample,@JsonKey(name: 'phone_number') String? phoneNumber, String? example,@JsonKey(name: 'flow_id', fromJson: asStringOrNull) String? flowId,@JsonKey(name: 'flow_action') String? flowAction,@JsonKey(name: 'navigate_screen') String? navigateScreen,@JsonKey(name: 'flow_external_id', fromJson: asStringOrNull) String? flowExternalId
});




}
/// @nodoc
class __$TemplateButtonCopyWithImpl<$Res>
    implements _$TemplateButtonCopyWith<$Res> {
  __$TemplateButtonCopyWithImpl(this._self, this._then);

  final _TemplateButton _self;
  final $Res Function(_TemplateButton) _then;

/// Create a copy of TemplateButton
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? text = null,Object? url = freezed,Object? urlExample = freezed,Object? phoneNumber = freezed,Object? example = freezed,Object? flowId = freezed,Object? flowAction = freezed,Object? navigateScreen = freezed,Object? flowExternalId = freezed,}) {
  return _then(_TemplateButton(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,urlExample: freezed == urlExample ? _self.urlExample : urlExample // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,example: freezed == example ? _self.example : example // ignore: cast_nullable_to_non_nullable
as String?,flowId: freezed == flowId ? _self.flowId : flowId // ignore: cast_nullable_to_non_nullable
as String?,flowAction: freezed == flowAction ? _self.flowAction : flowAction // ignore: cast_nullable_to_non_nullable
as String?,navigateScreen: freezed == navigateScreen ? _self.navigateScreen : navigateScreen // ignore: cast_nullable_to_non_nullable
as String?,flowExternalId: freezed == flowExternalId ? _self.flowExternalId : flowExternalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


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

@JsonKey(fromJson: asInt) int get id;@JsonKey(name: 'tenant_id', fromJson: asIntOrNull) int? get tenantId; String get name; String get channel; String get category; String get language; String get status; String get body; String? get subject; List<TemplateVariable> get variables;@JsonKey(name: 'header_type') String? get headerType;@JsonKey(name: 'header_text') String? get rawHeaderText;@JsonKey(name: 'header_sample') String? get headerSample;@JsonKey(name: 'header_media_url') String? get headerMediaUrl;@JsonKey(name: 'footer_text') String? get rawFooterText; List<TemplateButton> get buttons;@JsonKey(name: 'rejection_reason') String? get rejectionReason;@JsonKey(name: 'external_template_id', fromJson: asStringOrNull) String? get externalTemplateId; List<TemplateComponent> get components;@JsonKey(name: 'created_at') String? get createdAt;@JsonKey(name: 'updated_at') String? get updatedAt;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageTemplate&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tenantId, _this.tenantId) || other.tenantId == _this.tenantId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.channel, _this.channel) || other.channel == _this.channel)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&const DeepCollectionEquality().equals(other.variables, _this.variables)&&(identical(other.headerType, _this.headerType) || other.headerType == _this.headerType)&&(identical(other.rawHeaderText, _this.rawHeaderText) || other.rawHeaderText == _this.rawHeaderText)&&(identical(other.headerSample, _this.headerSample) || other.headerSample == _this.headerSample)&&(identical(other.headerMediaUrl, _this.headerMediaUrl) || other.headerMediaUrl == _this.headerMediaUrl)&&(identical(other.rawFooterText, _this.rawFooterText) || other.rawFooterText == _this.rawFooterText)&&const DeepCollectionEquality().equals(other.buttons, _this.buttons)&&(identical(other.rejectionReason, _this.rejectionReason) || other.rejectionReason == _this.rejectionReason)&&(identical(other.externalTemplateId, _this.externalTemplateId) || other.externalTemplateId == _this.externalTemplateId)&&const DeepCollectionEquality().equals(other.components, _this.components)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MessageTemplate;
  return Object.hashAll([runtimeType,_this.id,_this.tenantId,_this.name,_this.channel,_this.category,_this.language,_this.status,_this.body,_this.subject,const DeepCollectionEquality().hash(_this.variables),_this.headerType,_this.rawHeaderText,_this.headerSample,_this.headerMediaUrl,_this.rawFooterText,const DeepCollectionEquality().hash(_this.buttons),_this.rejectionReason,_this.externalTemplateId,const DeepCollectionEquality().hash(_this.components),_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as MessageTemplate;
  return 'MessageTemplate(id: ${_this.id}, tenantId: ${_this.tenantId}, name: ${_this.name}, channel: ${_this.channel}, category: ${_this.category}, language: ${_this.language}, status: ${_this.status}, body: ${_this.body}, subject: ${_this.subject}, variables: ${_this.variables}, headerType: ${_this.headerType}, rawHeaderText: ${_this.rawHeaderText}, headerSample: ${_this.headerSample}, headerMediaUrl: ${_this.headerMediaUrl}, rawFooterText: ${_this.rawFooterText}, buttons: ${_this.buttons}, rejectionReason: ${_this.rejectionReason}, externalTemplateId: ${_this.externalTemplateId}, components: ${_this.components}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $MessageTemplateCopyWith<$Res>  {
  factory $MessageTemplateCopyWith(MessageTemplate value, $Res Function(MessageTemplate) _then) = _$MessageTemplateCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: asInt) int id,@JsonKey(name: 'tenant_id', fromJson: asIntOrNull) int? tenantId, String name, String channel, String category, String language, String status, String body, String? subject, List<TemplateVariable> variables,@JsonKey(name: 'header_type') String? headerType,@JsonKey(name: 'header_text') String? rawHeaderText,@JsonKey(name: 'header_sample') String? headerSample,@JsonKey(name: 'header_media_url') String? headerMediaUrl,@JsonKey(name: 'footer_text') String? rawFooterText, List<TemplateButton> buttons,@JsonKey(name: 'rejection_reason') String? rejectionReason,@JsonKey(name: 'external_template_id', fromJson: asStringOrNull) String? externalTemplateId, List<TemplateComponent> components,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = freezed,Object? name = null,Object? channel = null,Object? category = null,Object? language = null,Object? status = null,Object? body = null,Object? subject = freezed,Object? variables = null,Object? headerType = freezed,Object? rawHeaderText = freezed,Object? headerSample = freezed,Object? headerMediaUrl = freezed,Object? rawFooterText = freezed,Object? buttons = null,Object? rejectionReason = freezed,Object? externalTemplateId = freezed,Object? components = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(MessageTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tenantId: freezed == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,variables: null == variables ? _self.variables : variables // ignore: cast_nullable_to_non_nullable
as List<TemplateVariable>,headerType: freezed == headerType ? _self.headerType : headerType // ignore: cast_nullable_to_non_nullable
as String?,rawHeaderText: freezed == rawHeaderText ? _self.rawHeaderText : rawHeaderText // ignore: cast_nullable_to_non_nullable
as String?,headerSample: freezed == headerSample ? _self.headerSample : headerSample // ignore: cast_nullable_to_non_nullable
as String?,headerMediaUrl: freezed == headerMediaUrl ? _self.headerMediaUrl : headerMediaUrl // ignore: cast_nullable_to_non_nullable
as String?,rawFooterText: freezed == rawFooterText ? _self.rawFooterText : rawFooterText // ignore: cast_nullable_to_non_nullable
as String?,buttons: null == buttons ? _self.buttons : buttons // ignore: cast_nullable_to_non_nullable
as List<TemplateButton>,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,externalTemplateId: freezed == externalTemplateId ? _self.externalTemplateId : externalTemplateId // ignore: cast_nullable_to_non_nullable
as String?,components: null == components ? _self.components : components // ignore: cast_nullable_to_non_nullable
as List<TemplateComponent>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id, @JsonKey(name: 'tenant_id', fromJson: asIntOrNull)  int? tenantId,  String name,  String channel,  String category,  String language,  String status,  String body,  String? subject,  List<TemplateVariable> variables, @JsonKey(name: 'header_type')  String? headerType, @JsonKey(name: 'header_text')  String? rawHeaderText, @JsonKey(name: 'header_sample')  String? headerSample, @JsonKey(name: 'header_media_url')  String? headerMediaUrl, @JsonKey(name: 'footer_text')  String? rawFooterText,  List<TemplateButton> buttons, @JsonKey(name: 'rejection_reason')  String? rejectionReason, @JsonKey(name: 'external_template_id', fromJson: asStringOrNull)  String? externalTemplateId,  List<TemplateComponent> components, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
return $default(_that.id,_that.tenantId,_that.name,_that.channel,_that.category,_that.language,_that.status,_that.body,_that.subject,_that.variables,_that.headerType,_that.rawHeaderText,_that.headerSample,_that.headerMediaUrl,_that.rawFooterText,_that.buttons,_that.rejectionReason,_that.externalTemplateId,_that.components,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id, @JsonKey(name: 'tenant_id', fromJson: asIntOrNull)  int? tenantId,  String name,  String channel,  String category,  String language,  String status,  String body,  String? subject,  List<TemplateVariable> variables, @JsonKey(name: 'header_type')  String? headerType, @JsonKey(name: 'header_text')  String? rawHeaderText, @JsonKey(name: 'header_sample')  String? headerSample, @JsonKey(name: 'header_media_url')  String? headerMediaUrl, @JsonKey(name: 'footer_text')  String? rawFooterText,  List<TemplateButton> buttons, @JsonKey(name: 'rejection_reason')  String? rejectionReason, @JsonKey(name: 'external_template_id', fromJson: asStringOrNull)  String? externalTemplateId,  List<TemplateComponent> components, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MessageTemplate():
return $default(_that.id,_that.tenantId,_that.name,_that.channel,_that.category,_that.language,_that.status,_that.body,_that.subject,_that.variables,_that.headerType,_that.rawHeaderText,_that.headerSample,_that.headerMediaUrl,_that.rawFooterText,_that.buttons,_that.rejectionReason,_that.externalTemplateId,_that.components,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: asInt)  int id, @JsonKey(name: 'tenant_id', fromJson: asIntOrNull)  int? tenantId,  String name,  String channel,  String category,  String language,  String status,  String body,  String? subject,  List<TemplateVariable> variables, @JsonKey(name: 'header_type')  String? headerType, @JsonKey(name: 'header_text')  String? rawHeaderText, @JsonKey(name: 'header_sample')  String? headerSample, @JsonKey(name: 'header_media_url')  String? headerMediaUrl, @JsonKey(name: 'footer_text')  String? rawFooterText,  List<TemplateButton> buttons, @JsonKey(name: 'rejection_reason')  String? rejectionReason, @JsonKey(name: 'external_template_id', fromJson: asStringOrNull)  String? externalTemplateId,  List<TemplateComponent> components, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
return $default(_that.id,_that.tenantId,_that.name,_that.channel,_that.category,_that.language,_that.status,_that.body,_that.subject,_that.variables,_that.headerType,_that.rawHeaderText,_that.headerSample,_that.headerMediaUrl,_that.rawFooterText,_that.buttons,_that.rejectionReason,_that.externalTemplateId,_that.components,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessageTemplate extends MessageTemplate {
  const _MessageTemplate({@JsonKey(fromJson: asInt) required this.id, @JsonKey(name: 'tenant_id', fromJson: asIntOrNull) this.tenantId, required this.name, this.channel = 'whatsapp', this.category = '', this.language = 'en', this.status = 'draft', this.body = '', this.subject,  List<TemplateVariable> variables = const [], @JsonKey(name: 'header_type') this.headerType, @JsonKey(name: 'header_text') this.rawHeaderText, @JsonKey(name: 'header_sample') this.headerSample, @JsonKey(name: 'header_media_url') this.headerMediaUrl, @JsonKey(name: 'footer_text') this.rawFooterText,  List<TemplateButton> buttons = const [], @JsonKey(name: 'rejection_reason') this.rejectionReason, @JsonKey(name: 'external_template_id', fromJson: asStringOrNull) this.externalTemplateId,  List<TemplateComponent> components = const [], @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt}): _variables = variables,_buttons = buttons,_components = components,super._();
  factory _MessageTemplate.fromJson(Map<String, dynamic> json) => _$MessageTemplateFromJson(json);

@override@JsonKey(fromJson: asInt) final  int id;
@override@JsonKey(name: 'tenant_id', fromJson: asIntOrNull) final  int? tenantId;
@override final  String name;
@override@JsonKey() final  String channel;
@override@JsonKey() final  String category;
@override@JsonKey() final  String language;
@override@JsonKey() final  String status;
@override@JsonKey() final  String body;
@override final  String? subject;
 final  List<TemplateVariable> _variables;
@override@JsonKey() List<TemplateVariable> get variables {
  if (_variables is EqualUnmodifiableListView) return _variables;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variables);
}

@override@JsonKey(name: 'header_type') final  String? headerType;
@override@JsonKey(name: 'header_text') final  String? rawHeaderText;
@override@JsonKey(name: 'header_sample') final  String? headerSample;
@override@JsonKey(name: 'header_media_url') final  String? headerMediaUrl;
@override@JsonKey(name: 'footer_text') final  String? rawFooterText;
 final  List<TemplateButton> _buttons;
@override@JsonKey() List<TemplateButton> get buttons {
  if (_buttons is EqualUnmodifiableListView) return _buttons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_buttons);
}

@override@JsonKey(name: 'rejection_reason') final  String? rejectionReason;
@override@JsonKey(name: 'external_template_id', fromJson: asStringOrNull) final  String? externalTemplateId;
 final  List<TemplateComponent> _components;
@override@JsonKey() List<TemplateComponent> get components {
  if (_components is EqualUnmodifiableListView) return _components;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_components);
}

@override@JsonKey(name: 'created_at') final  String? createdAt;
@override@JsonKey(name: 'updated_at') final  String? updatedAt;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageTemplate&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.name, name) || other.name == name)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.category, category) || other.category == category)&&(identical(other.language, language) || other.language == language)&&(identical(other.status, status) || other.status == status)&&(identical(other.body, body) || other.body == body)&&(identical(other.subject, subject) || other.subject == subject)&&const DeepCollectionEquality().equals(other.variables, _variables)&&(identical(other.headerType, headerType) || other.headerType == headerType)&&(identical(other.rawHeaderText, rawHeaderText) || other.rawHeaderText == rawHeaderText)&&(identical(other.headerSample, headerSample) || other.headerSample == headerSample)&&(identical(other.headerMediaUrl, headerMediaUrl) || other.headerMediaUrl == headerMediaUrl)&&(identical(other.rawFooterText, rawFooterText) || other.rawFooterText == rawFooterText)&&const DeepCollectionEquality().equals(other.buttons, _buttons)&&(identical(other.rejectionReason, rejectionReason) || other.rejectionReason == rejectionReason)&&(identical(other.externalTemplateId, externalTemplateId) || other.externalTemplateId == externalTemplateId)&&const DeepCollectionEquality().equals(other.components, _components)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,tenantId,name,channel,category,language,status,body,subject,const DeepCollectionEquality().hash(_variables),headerType,rawHeaderText,headerSample,headerMediaUrl,rawFooterText,const DeepCollectionEquality().hash(_buttons),rejectionReason,externalTemplateId,const DeepCollectionEquality().hash(_components),createdAt,updatedAt]);
}

@override
String toString() {
    return 'MessageTemplate(id: $id, tenantId: $tenantId, name: $name, channel: $channel, category: $category, language: $language, status: $status, body: $body, subject: $subject, variables: $variables, headerType: $headerType, rawHeaderText: $rawHeaderText, headerSample: $headerSample, headerMediaUrl: $headerMediaUrl, rawFooterText: $rawFooterText, buttons: $buttons, rejectionReason: $rejectionReason, externalTemplateId: $externalTemplateId, components: $components, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MessageTemplateCopyWith<$Res> implements $MessageTemplateCopyWith<$Res> {
  factory _$MessageTemplateCopyWith(_MessageTemplate value, $Res Function(_MessageTemplate) _then) = __$MessageTemplateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: asInt) int id,@JsonKey(name: 'tenant_id', fromJson: asIntOrNull) int? tenantId, String name, String channel, String category, String language, String status, String body, String? subject, List<TemplateVariable> variables,@JsonKey(name: 'header_type') String? headerType,@JsonKey(name: 'header_text') String? rawHeaderText,@JsonKey(name: 'header_sample') String? headerSample,@JsonKey(name: 'header_media_url') String? headerMediaUrl,@JsonKey(name: 'footer_text') String? rawFooterText, List<TemplateButton> buttons,@JsonKey(name: 'rejection_reason') String? rejectionReason,@JsonKey(name: 'external_template_id', fromJson: asStringOrNull) String? externalTemplateId, List<TemplateComponent> components,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = freezed,Object? name = null,Object? channel = null,Object? category = null,Object? language = null,Object? status = null,Object? body = null,Object? subject = freezed,Object? variables = null,Object? headerType = freezed,Object? rawHeaderText = freezed,Object? headerSample = freezed,Object? headerMediaUrl = freezed,Object? rawFooterText = freezed,Object? buttons = null,Object? rejectionReason = freezed,Object? externalTemplateId = freezed,Object? components = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_MessageTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tenantId: freezed == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,variables: null == variables ? _self._variables : variables // ignore: cast_nullable_to_non_nullable
as List<TemplateVariable>,headerType: freezed == headerType ? _self.headerType : headerType // ignore: cast_nullable_to_non_nullable
as String?,rawHeaderText: freezed == rawHeaderText ? _self.rawHeaderText : rawHeaderText // ignore: cast_nullable_to_non_nullable
as String?,headerSample: freezed == headerSample ? _self.headerSample : headerSample // ignore: cast_nullable_to_non_nullable
as String?,headerMediaUrl: freezed == headerMediaUrl ? _self.headerMediaUrl : headerMediaUrl // ignore: cast_nullable_to_non_nullable
as String?,rawFooterText: freezed == rawFooterText ? _self.rawFooterText : rawFooterText // ignore: cast_nullable_to_non_nullable
as String?,buttons: null == buttons ? _self._buttons : buttons // ignore: cast_nullable_to_non_nullable
as List<TemplateButton>,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,externalTemplateId: freezed == externalTemplateId ? _self.externalTemplateId : externalTemplateId // ignore: cast_nullable_to_non_nullable
as String?,components: null == components ? _self._components : components // ignore: cast_nullable_to_non_nullable
as List<TemplateComponent>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
