// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatThreadResponse {

 bool get success; List<ChatThreadEntry> get data; ChatPagination? get pagination;
/// Create a copy of ChatThreadResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatThreadResponseCopyWith<ChatThreadResponse> get copyWith => _$ChatThreadResponseCopyWithImpl<ChatThreadResponse>(this as ChatThreadResponse, _$identity);

  /// Serializes this ChatThreadResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatThreadResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatThreadResponse&&(identical(other.success, _this.success) || other.success == _this.success)&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.pagination, _this.pagination) || other.pagination == _this.pagination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatThreadResponse;
  return Object.hash(runtimeType,_this.success,const DeepCollectionEquality().hash(_this.data),_this.pagination);
}

@override
String toString() {
  final _this = this as ChatThreadResponse;
  return 'ChatThreadResponse(success: ${_this.success}, data: ${_this.data}, pagination: ${_this.pagination})';
}


}

/// @nodoc
abstract mixin class $ChatThreadResponseCopyWith<$Res>  {
  factory $ChatThreadResponseCopyWith(ChatThreadResponse value, $Res Function(ChatThreadResponse) _then) = _$ChatThreadResponseCopyWithImpl;
@useResult
$Res call({
 bool success, List<ChatThreadEntry> data, ChatPagination? pagination
});


$ChatPaginationCopyWith<$Res>? get pagination;

}
/// @nodoc
class _$ChatThreadResponseCopyWithImpl<$Res>
    implements $ChatThreadResponseCopyWith<$Res> {
  _$ChatThreadResponseCopyWithImpl(this._self, this._then);

  final ChatThreadResponse _self;
  final $Res Function(ChatThreadResponse) _then;

/// Create a copy of ChatThreadResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? data = null,Object? pagination = freezed,}) {
  return _then(ChatThreadResponse(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<ChatThreadEntry>,pagination: freezed == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as ChatPagination?,
  ));
}
/// Create a copy of ChatThreadResponse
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


/// Adds pattern-matching-related methods to [ChatThreadResponse].
extension ChatThreadResponsePatterns on ChatThreadResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatThreadResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatThreadResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatThreadResponse value)  $default,){
final _that = this;
switch (_that) {
case _ChatThreadResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatThreadResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ChatThreadResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  List<ChatThreadEntry> data,  ChatPagination? pagination)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatThreadResponse() when $default != null:
return $default(_that.success,_that.data,_that.pagination);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  List<ChatThreadEntry> data,  ChatPagination? pagination)  $default,) {final _that = this;
switch (_that) {
case _ChatThreadResponse():
return $default(_that.success,_that.data,_that.pagination);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  List<ChatThreadEntry> data,  ChatPagination? pagination)?  $default,) {final _that = this;
switch (_that) {
case _ChatThreadResponse() when $default != null:
return $default(_that.success,_that.data,_that.pagination);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatThreadResponse implements ChatThreadResponse {
  const _ChatThreadResponse({this.success = true,  List<ChatThreadEntry> data = const [], this.pagination}): _data = data;
  factory _ChatThreadResponse.fromJson(Map<String, dynamic> json) => _$ChatThreadResponseFromJson(json);

@override@JsonKey() final  bool success;
 final  List<ChatThreadEntry> _data;
@override@JsonKey() List<ChatThreadEntry> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  ChatPagination? pagination;

/// Create a copy of ChatThreadResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatThreadResponseCopyWith<_ChatThreadResponse> get copyWith => __$ChatThreadResponseCopyWithImpl<_ChatThreadResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatThreadResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatThreadResponse&&(identical(other.success, success) || other.success == success)&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.pagination, pagination) || other.pagination == pagination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,const DeepCollectionEquality().hash(_data),pagination);
}

@override
String toString() {
    return 'ChatThreadResponse(success: $success, data: $data, pagination: $pagination)';
}


}

/// @nodoc
abstract mixin class _$ChatThreadResponseCopyWith<$Res> implements $ChatThreadResponseCopyWith<$Res> {
  factory _$ChatThreadResponseCopyWith(_ChatThreadResponse value, $Res Function(_ChatThreadResponse) _then) = __$ChatThreadResponseCopyWithImpl;
@override @useResult
$Res call({
 bool success, List<ChatThreadEntry> data, ChatPagination? pagination
});


@override $ChatPaginationCopyWith<$Res>? get pagination;

}
/// @nodoc
class __$ChatThreadResponseCopyWithImpl<$Res>
    implements _$ChatThreadResponseCopyWith<$Res> {
  __$ChatThreadResponseCopyWithImpl(this._self, this._then);

  final _ChatThreadResponse _self;
  final $Res Function(_ChatThreadResponse) _then;

/// Create a copy of ChatThreadResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? data = null,Object? pagination = freezed,}) {
  return _then(_ChatThreadResponse(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<ChatThreadEntry>,pagination: freezed == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as ChatPagination?,
  ));
}

/// Create a copy of ChatThreadResponse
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


/// @nodoc
mixin _$ChatTemplateButton {

 String get type; String get text; String? get url;@JsonKey(name: 'url_example') String? get urlExample;@JsonKey(name: 'phone_number') String? get phoneNumber;
/// Create a copy of ChatTemplateButton
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatTemplateButtonCopyWith<ChatTemplateButton> get copyWith => _$ChatTemplateButtonCopyWithImpl<ChatTemplateButton>(this as ChatTemplateButton, _$identity);

  /// Serializes this ChatTemplateButton to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatTemplateButton;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatTemplateButton&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.urlExample, _this.urlExample) || other.urlExample == _this.urlExample)&&(identical(other.phoneNumber, _this.phoneNumber) || other.phoneNumber == _this.phoneNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatTemplateButton;
  return Object.hash(runtimeType,_this.type,_this.text,_this.url,_this.urlExample,_this.phoneNumber);
}

@override
String toString() {
  final _this = this as ChatTemplateButton;
  return 'ChatTemplateButton(type: ${_this.type}, text: ${_this.text}, url: ${_this.url}, urlExample: ${_this.urlExample}, phoneNumber: ${_this.phoneNumber})';
}


}

/// @nodoc
abstract mixin class $ChatTemplateButtonCopyWith<$Res>  {
  factory $ChatTemplateButtonCopyWith(ChatTemplateButton value, $Res Function(ChatTemplateButton) _then) = _$ChatTemplateButtonCopyWithImpl;
@useResult
$Res call({
 String type, String text, String? url,@JsonKey(name: 'url_example') String? urlExample,@JsonKey(name: 'phone_number') String? phoneNumber
});




}
/// @nodoc
class _$ChatTemplateButtonCopyWithImpl<$Res>
    implements $ChatTemplateButtonCopyWith<$Res> {
  _$ChatTemplateButtonCopyWithImpl(this._self, this._then);

  final ChatTemplateButton _self;
  final $Res Function(ChatTemplateButton) _then;

/// Create a copy of ChatTemplateButton
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? text = null,Object? url = freezed,Object? urlExample = freezed,Object? phoneNumber = freezed,}) {
  return _then(ChatTemplateButton(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,urlExample: freezed == urlExample ? _self.urlExample : urlExample // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatTemplateButton].
extension ChatTemplateButtonPatterns on ChatTemplateButton {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatTemplateButton value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatTemplateButton() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatTemplateButton value)  $default,){
final _that = this;
switch (_that) {
case _ChatTemplateButton():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatTemplateButton value)?  $default,){
final _that = this;
switch (_that) {
case _ChatTemplateButton() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String text,  String? url, @JsonKey(name: 'url_example')  String? urlExample, @JsonKey(name: 'phone_number')  String? phoneNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatTemplateButton() when $default != null:
return $default(_that.type,_that.text,_that.url,_that.urlExample,_that.phoneNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String text,  String? url, @JsonKey(name: 'url_example')  String? urlExample, @JsonKey(name: 'phone_number')  String? phoneNumber)  $default,) {final _that = this;
switch (_that) {
case _ChatTemplateButton():
return $default(_that.type,_that.text,_that.url,_that.urlExample,_that.phoneNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String text,  String? url, @JsonKey(name: 'url_example')  String? urlExample, @JsonKey(name: 'phone_number')  String? phoneNumber)?  $default,) {final _that = this;
switch (_that) {
case _ChatTemplateButton() when $default != null:
return $default(_that.type,_that.text,_that.url,_that.urlExample,_that.phoneNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatTemplateButton implements ChatTemplateButton {
  const _ChatTemplateButton({this.type = 'QUICK_REPLY', this.text = '', this.url, @JsonKey(name: 'url_example') this.urlExample, @JsonKey(name: 'phone_number') this.phoneNumber});
  factory _ChatTemplateButton.fromJson(Map<String, dynamic> json) => _$ChatTemplateButtonFromJson(json);

@override@JsonKey() final  String type;
@override@JsonKey() final  String text;
@override final  String? url;
@override@JsonKey(name: 'url_example') final  String? urlExample;
@override@JsonKey(name: 'phone_number') final  String? phoneNumber;

/// Create a copy of ChatTemplateButton
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatTemplateButtonCopyWith<_ChatTemplateButton> get copyWith => __$ChatTemplateButtonCopyWithImpl<_ChatTemplateButton>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatTemplateButtonToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatTemplateButton&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.url, url) || other.url == url)&&(identical(other.urlExample, urlExample) || other.urlExample == urlExample)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,text,url,urlExample,phoneNumber);
}

@override
String toString() {
    return 'ChatTemplateButton(type: $type, text: $text, url: $url, urlExample: $urlExample, phoneNumber: $phoneNumber)';
}


}

/// @nodoc
abstract mixin class _$ChatTemplateButtonCopyWith<$Res> implements $ChatTemplateButtonCopyWith<$Res> {
  factory _$ChatTemplateButtonCopyWith(_ChatTemplateButton value, $Res Function(_ChatTemplateButton) _then) = __$ChatTemplateButtonCopyWithImpl;
@override @useResult
$Res call({
 String type, String text, String? url,@JsonKey(name: 'url_example') String? urlExample,@JsonKey(name: 'phone_number') String? phoneNumber
});




}
/// @nodoc
class __$ChatTemplateButtonCopyWithImpl<$Res>
    implements _$ChatTemplateButtonCopyWith<$Res> {
  __$ChatTemplateButtonCopyWithImpl(this._self, this._then);

  final _ChatTemplateButton _self;
  final $Res Function(_ChatTemplateButton) _then;

/// Create a copy of ChatTemplateButton
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? text = null,Object? url = freezed,Object? urlExample = freezed,Object? phoneNumber = freezed,}) {
  return _then(_ChatTemplateButton(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,urlExample: freezed == urlExample ? _self.urlExample : urlExample // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ChatTemplatePayload {

@JsonKey(fromJson: _stringFromJson) String get id; String get name;@JsonKey(name: 'header_type') String? get headerType;@JsonKey(name: 'header_text') String? get headerText;@JsonKey(name: 'header_media_url') String? get headerMediaUrl;@JsonKey(name: 'footer_text') String? get footerText; List<ChatTemplateButton> get buttons;
/// Create a copy of ChatTemplatePayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatTemplatePayloadCopyWith<ChatTemplatePayload> get copyWith => _$ChatTemplatePayloadCopyWithImpl<ChatTemplatePayload>(this as ChatTemplatePayload, _$identity);

  /// Serializes this ChatTemplatePayload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatTemplatePayload;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatTemplatePayload&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.headerType, _this.headerType) || other.headerType == _this.headerType)&&(identical(other.headerText, _this.headerText) || other.headerText == _this.headerText)&&(identical(other.headerMediaUrl, _this.headerMediaUrl) || other.headerMediaUrl == _this.headerMediaUrl)&&(identical(other.footerText, _this.footerText) || other.footerText == _this.footerText)&&const DeepCollectionEquality().equals(other.buttons, _this.buttons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatTemplatePayload;
  return Object.hash(runtimeType,_this.id,_this.name,_this.headerType,_this.headerText,_this.headerMediaUrl,_this.footerText,const DeepCollectionEquality().hash(_this.buttons));
}

@override
String toString() {
  final _this = this as ChatTemplatePayload;
  return 'ChatTemplatePayload(id: ${_this.id}, name: ${_this.name}, headerType: ${_this.headerType}, headerText: ${_this.headerText}, headerMediaUrl: ${_this.headerMediaUrl}, footerText: ${_this.footerText}, buttons: ${_this.buttons})';
}


}

/// @nodoc
abstract mixin class $ChatTemplatePayloadCopyWith<$Res>  {
  factory $ChatTemplatePayloadCopyWith(ChatTemplatePayload value, $Res Function(ChatTemplatePayload) _then) = _$ChatTemplatePayloadCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id, String name,@JsonKey(name: 'header_type') String? headerType,@JsonKey(name: 'header_text') String? headerText,@JsonKey(name: 'header_media_url') String? headerMediaUrl,@JsonKey(name: 'footer_text') String? footerText, List<ChatTemplateButton> buttons
});




}
/// @nodoc
class _$ChatTemplatePayloadCopyWithImpl<$Res>
    implements $ChatTemplatePayloadCopyWith<$Res> {
  _$ChatTemplatePayloadCopyWithImpl(this._self, this._then);

  final ChatTemplatePayload _self;
  final $Res Function(ChatTemplatePayload) _then;

/// Create a copy of ChatTemplatePayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? headerType = freezed,Object? headerText = freezed,Object? headerMediaUrl = freezed,Object? footerText = freezed,Object? buttons = null,}) {
  return _then(ChatTemplatePayload(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,headerType: freezed == headerType ? _self.headerType : headerType // ignore: cast_nullable_to_non_nullable
as String?,headerText: freezed == headerText ? _self.headerText : headerText // ignore: cast_nullable_to_non_nullable
as String?,headerMediaUrl: freezed == headerMediaUrl ? _self.headerMediaUrl : headerMediaUrl // ignore: cast_nullable_to_non_nullable
as String?,footerText: freezed == footerText ? _self.footerText : footerText // ignore: cast_nullable_to_non_nullable
as String?,buttons: null == buttons ? _self.buttons : buttons // ignore: cast_nullable_to_non_nullable
as List<ChatTemplateButton>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatTemplatePayload].
extension ChatTemplatePayloadPatterns on ChatTemplatePayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatTemplatePayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatTemplatePayload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatTemplatePayload value)  $default,){
final _that = this;
switch (_that) {
case _ChatTemplatePayload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatTemplatePayload value)?  $default,){
final _that = this;
switch (_that) {
case _ChatTemplatePayload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id,  String name, @JsonKey(name: 'header_type')  String? headerType, @JsonKey(name: 'header_text')  String? headerText, @JsonKey(name: 'header_media_url')  String? headerMediaUrl, @JsonKey(name: 'footer_text')  String? footerText,  List<ChatTemplateButton> buttons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatTemplatePayload() when $default != null:
return $default(_that.id,_that.name,_that.headerType,_that.headerText,_that.headerMediaUrl,_that.footerText,_that.buttons);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id,  String name, @JsonKey(name: 'header_type')  String? headerType, @JsonKey(name: 'header_text')  String? headerText, @JsonKey(name: 'header_media_url')  String? headerMediaUrl, @JsonKey(name: 'footer_text')  String? footerText,  List<ChatTemplateButton> buttons)  $default,) {final _that = this;
switch (_that) {
case _ChatTemplatePayload():
return $default(_that.id,_that.name,_that.headerType,_that.headerText,_that.headerMediaUrl,_that.footerText,_that.buttons);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _stringFromJson)  String id,  String name, @JsonKey(name: 'header_type')  String? headerType, @JsonKey(name: 'header_text')  String? headerText, @JsonKey(name: 'header_media_url')  String? headerMediaUrl, @JsonKey(name: 'footer_text')  String? footerText,  List<ChatTemplateButton> buttons)?  $default,) {final _that = this;
switch (_that) {
case _ChatTemplatePayload() when $default != null:
return $default(_that.id,_that.name,_that.headerType,_that.headerText,_that.headerMediaUrl,_that.footerText,_that.buttons);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatTemplatePayload implements ChatTemplatePayload {
  const _ChatTemplatePayload({@JsonKey(fromJson: _stringFromJson) required this.id, this.name = '', @JsonKey(name: 'header_type') this.headerType, @JsonKey(name: 'header_text') this.headerText, @JsonKey(name: 'header_media_url') this.headerMediaUrl, @JsonKey(name: 'footer_text') this.footerText,  List<ChatTemplateButton> buttons = const []}): _buttons = buttons;
  factory _ChatTemplatePayload.fromJson(Map<String, dynamic> json) => _$ChatTemplatePayloadFromJson(json);

@override@JsonKey(fromJson: _stringFromJson) final  String id;
@override@JsonKey() final  String name;
@override@JsonKey(name: 'header_type') final  String? headerType;
@override@JsonKey(name: 'header_text') final  String? headerText;
@override@JsonKey(name: 'header_media_url') final  String? headerMediaUrl;
@override@JsonKey(name: 'footer_text') final  String? footerText;
 final  List<ChatTemplateButton> _buttons;
@override@JsonKey() List<ChatTemplateButton> get buttons {
  if (_buttons is EqualUnmodifiableListView) return _buttons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_buttons);
}


/// Create a copy of ChatTemplatePayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatTemplatePayloadCopyWith<_ChatTemplatePayload> get copyWith => __$ChatTemplatePayloadCopyWithImpl<_ChatTemplatePayload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatTemplatePayloadToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatTemplatePayload&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.headerType, headerType) || other.headerType == headerType)&&(identical(other.headerText, headerText) || other.headerText == headerText)&&(identical(other.headerMediaUrl, headerMediaUrl) || other.headerMediaUrl == headerMediaUrl)&&(identical(other.footerText, footerText) || other.footerText == footerText)&&const DeepCollectionEquality().equals(other.buttons, _buttons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,headerType,headerText,headerMediaUrl,footerText,const DeepCollectionEquality().hash(_buttons));
}

@override
String toString() {
    return 'ChatTemplatePayload(id: $id, name: $name, headerType: $headerType, headerText: $headerText, headerMediaUrl: $headerMediaUrl, footerText: $footerText, buttons: $buttons)';
}


}

/// @nodoc
abstract mixin class _$ChatTemplatePayloadCopyWith<$Res> implements $ChatTemplatePayloadCopyWith<$Res> {
  factory _$ChatTemplatePayloadCopyWith(_ChatTemplatePayload value, $Res Function(_ChatTemplatePayload) _then) = __$ChatTemplatePayloadCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id, String name,@JsonKey(name: 'header_type') String? headerType,@JsonKey(name: 'header_text') String? headerText,@JsonKey(name: 'header_media_url') String? headerMediaUrl,@JsonKey(name: 'footer_text') String? footerText, List<ChatTemplateButton> buttons
});




}
/// @nodoc
class __$ChatTemplatePayloadCopyWithImpl<$Res>
    implements _$ChatTemplatePayloadCopyWith<$Res> {
  __$ChatTemplatePayloadCopyWithImpl(this._self, this._then);

  final _ChatTemplatePayload _self;
  final $Res Function(_ChatTemplatePayload) _then;

/// Create a copy of ChatTemplatePayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? headerType = freezed,Object? headerText = freezed,Object? headerMediaUrl = freezed,Object? footerText = freezed,Object? buttons = null,}) {
  return _then(_ChatTemplatePayload(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,headerType: freezed == headerType ? _self.headerType : headerType // ignore: cast_nullable_to_non_nullable
as String?,headerText: freezed == headerText ? _self.headerText : headerText // ignore: cast_nullable_to_non_nullable
as String?,headerMediaUrl: freezed == headerMediaUrl ? _self.headerMediaUrl : headerMediaUrl // ignore: cast_nullable_to_non_nullable
as String?,footerText: freezed == footerText ? _self.footerText : footerText // ignore: cast_nullable_to_non_nullable
as String?,buttons: null == buttons ? _self._buttons : buttons // ignore: cast_nullable_to_non_nullable
as List<ChatTemplateButton>,
  ));
}


}


/// @nodoc
mixin _$ChatThreadEntry {

@JsonKey(fromJson: _stringFromJson) String get id;@JsonKey(name: 'conversation_id', fromJson: _stringFromJson) String get conversationId;@JsonKey(name: 'tenant_id', fromJson: _nullableStringFromJson) String? get tenantId;@JsonKey(name: 'entry_type') String get entryType; String get direction;@JsonKey(name: 'sender_type') String? get senderType;@JsonKey(name: 'sender_id', fromJson: _nullableStringFromJson) String? get senderId;@JsonKey(name: 'content_type') String get contentType; String? get body;@JsonKey(name: 'template_id', fromJson: _nullableStringFromJson) String? get templateId;@JsonKey(name: 'provider_message_id') String? get providerMessageId; String get status;@JsonKey(name: 'error_message') String? get errorMessage;@JsonKey(name: 'author_user_id', fromJson: _nullableStringFromJson) String? get authorUserId;@JsonKey(name: 'author_name') String? get authorName;@JsonKey(name: 'created_by_name') String? get createdByName;@JsonKey(name: 'created_at') String? get createdAt; ChatTemplatePayload? get template; Map<String, dynamic>? get metadata;@JsonKey(includeFromJson: false, includeToJson: false) bool get isOptimistic;@JsonKey(includeFromJson: false, includeToJson: false) String? get localFilePath;
/// Create a copy of ChatThreadEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatThreadEntryCopyWith<ChatThreadEntry> get copyWith => _$ChatThreadEntryCopyWithImpl<ChatThreadEntry>(this as ChatThreadEntry, _$identity);

  /// Serializes this ChatThreadEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatThreadEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatThreadEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.conversationId, _this.conversationId) || other.conversationId == _this.conversationId)&&(identical(other.tenantId, _this.tenantId) || other.tenantId == _this.tenantId)&&(identical(other.entryType, _this.entryType) || other.entryType == _this.entryType)&&(identical(other.direction, _this.direction) || other.direction == _this.direction)&&(identical(other.senderType, _this.senderType) || other.senderType == _this.senderType)&&(identical(other.senderId, _this.senderId) || other.senderId == _this.senderId)&&(identical(other.contentType, _this.contentType) || other.contentType == _this.contentType)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.templateId, _this.templateId) || other.templateId == _this.templateId)&&(identical(other.providerMessageId, _this.providerMessageId) || other.providerMessageId == _this.providerMessageId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.authorUserId, _this.authorUserId) || other.authorUserId == _this.authorUserId)&&(identical(other.authorName, _this.authorName) || other.authorName == _this.authorName)&&(identical(other.createdByName, _this.createdByName) || other.createdByName == _this.createdByName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.template, _this.template) || other.template == _this.template)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&(identical(other.isOptimistic, _this.isOptimistic) || other.isOptimistic == _this.isOptimistic)&&(identical(other.localFilePath, _this.localFilePath) || other.localFilePath == _this.localFilePath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatThreadEntry;
  return Object.hashAll([runtimeType,_this.id,_this.conversationId,_this.tenantId,_this.entryType,_this.direction,_this.senderType,_this.senderId,_this.contentType,_this.body,_this.templateId,_this.providerMessageId,_this.status,_this.errorMessage,_this.authorUserId,_this.authorName,_this.createdByName,_this.createdAt,_this.template,const DeepCollectionEquality().hash(_this.metadata),_this.isOptimistic,_this.localFilePath]);
}

@override
String toString() {
  final _this = this as ChatThreadEntry;
  return 'ChatThreadEntry(id: ${_this.id}, conversationId: ${_this.conversationId}, tenantId: ${_this.tenantId}, entryType: ${_this.entryType}, direction: ${_this.direction}, senderType: ${_this.senderType}, senderId: ${_this.senderId}, contentType: ${_this.contentType}, body: ${_this.body}, templateId: ${_this.templateId}, providerMessageId: ${_this.providerMessageId}, status: ${_this.status}, errorMessage: ${_this.errorMessage}, authorUserId: ${_this.authorUserId}, authorName: ${_this.authorName}, createdByName: ${_this.createdByName}, createdAt: ${_this.createdAt}, template: ${_this.template}, metadata: ${_this.metadata}, isOptimistic: ${_this.isOptimistic}, localFilePath: ${_this.localFilePath})';
}


}

/// @nodoc
abstract mixin class $ChatThreadEntryCopyWith<$Res>  {
  factory $ChatThreadEntryCopyWith(ChatThreadEntry value, $Res Function(ChatThreadEntry) _then) = _$ChatThreadEntryCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id,@JsonKey(name: 'conversation_id', fromJson: _stringFromJson) String conversationId,@JsonKey(name: 'tenant_id', fromJson: _nullableStringFromJson) String? tenantId,@JsonKey(name: 'entry_type') String entryType, String direction,@JsonKey(name: 'sender_type') String? senderType,@JsonKey(name: 'sender_id', fromJson: _nullableStringFromJson) String? senderId,@JsonKey(name: 'content_type') String contentType, String? body,@JsonKey(name: 'template_id', fromJson: _nullableStringFromJson) String? templateId,@JsonKey(name: 'provider_message_id') String? providerMessageId, String status,@JsonKey(name: 'error_message') String? errorMessage,@JsonKey(name: 'author_user_id', fromJson: _nullableStringFromJson) String? authorUserId,@JsonKey(name: 'author_name') String? authorName,@JsonKey(name: 'created_by_name') String? createdByName,@JsonKey(name: 'created_at') String? createdAt, ChatTemplatePayload? template, Map<String, dynamic>? metadata,@JsonKey(includeFromJson: false, includeToJson: false) bool isOptimistic,@JsonKey(includeFromJson: false, includeToJson: false) String? localFilePath
});


$ChatTemplatePayloadCopyWith<$Res>? get template;

}
/// @nodoc
class _$ChatThreadEntryCopyWithImpl<$Res>
    implements $ChatThreadEntryCopyWith<$Res> {
  _$ChatThreadEntryCopyWithImpl(this._self, this._then);

  final ChatThreadEntry _self;
  final $Res Function(ChatThreadEntry) _then;

/// Create a copy of ChatThreadEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? conversationId = null,Object? tenantId = freezed,Object? entryType = null,Object? direction = null,Object? senderType = freezed,Object? senderId = freezed,Object? contentType = null,Object? body = freezed,Object? templateId = freezed,Object? providerMessageId = freezed,Object? status = null,Object? errorMessage = freezed,Object? authorUserId = freezed,Object? authorName = freezed,Object? createdByName = freezed,Object? createdAt = freezed,Object? template = freezed,Object? metadata = freezed,Object? isOptimistic = null,Object? localFilePath = freezed,}) {
  return _then(ChatThreadEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as String,tenantId: freezed == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String?,entryType: null == entryType ? _self.entryType : entryType // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String,senderType: freezed == senderType ? _self.senderType : senderType // ignore: cast_nullable_to_non_nullable
as String?,senderId: freezed == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String?,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,providerMessageId: freezed == providerMessageId ? _self.providerMessageId : providerMessageId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,authorUserId: freezed == authorUserId ? _self.authorUserId : authorUserId // ignore: cast_nullable_to_non_nullable
as String?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,createdByName: freezed == createdByName ? _self.createdByName : createdByName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,template: freezed == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as ChatTemplatePayload?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,isOptimistic: null == isOptimistic ? _self.isOptimistic : isOptimistic // ignore: cast_nullable_to_non_nullable
as bool,localFilePath: freezed == localFilePath ? _self.localFilePath : localFilePath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ChatThreadEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatTemplatePayloadCopyWith<$Res>? get template {
    if (_self.template == null) {
    return null;
  }

  return $ChatTemplatePayloadCopyWith<$Res>(_self.template!, (value) {
    return _then(_self.copyWith(template: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatThreadEntry].
extension ChatThreadEntryPatterns on ChatThreadEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatThreadEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatThreadEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatThreadEntry value)  $default,){
final _that = this;
switch (_that) {
case _ChatThreadEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatThreadEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ChatThreadEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id, @JsonKey(name: 'conversation_id', fromJson: _stringFromJson)  String conversationId, @JsonKey(name: 'tenant_id', fromJson: _nullableStringFromJson)  String? tenantId, @JsonKey(name: 'entry_type')  String entryType,  String direction, @JsonKey(name: 'sender_type')  String? senderType, @JsonKey(name: 'sender_id', fromJson: _nullableStringFromJson)  String? senderId, @JsonKey(name: 'content_type')  String contentType,  String? body, @JsonKey(name: 'template_id', fromJson: _nullableStringFromJson)  String? templateId, @JsonKey(name: 'provider_message_id')  String? providerMessageId,  String status, @JsonKey(name: 'error_message')  String? errorMessage, @JsonKey(name: 'author_user_id', fromJson: _nullableStringFromJson)  String? authorUserId, @JsonKey(name: 'author_name')  String? authorName, @JsonKey(name: 'created_by_name')  String? createdByName, @JsonKey(name: 'created_at')  String? createdAt,  ChatTemplatePayload? template,  Map<String, dynamic>? metadata, @JsonKey(includeFromJson: false, includeToJson: false)  bool isOptimistic, @JsonKey(includeFromJson: false, includeToJson: false)  String? localFilePath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatThreadEntry() when $default != null:
return $default(_that.id,_that.conversationId,_that.tenantId,_that.entryType,_that.direction,_that.senderType,_that.senderId,_that.contentType,_that.body,_that.templateId,_that.providerMessageId,_that.status,_that.errorMessage,_that.authorUserId,_that.authorName,_that.createdByName,_that.createdAt,_that.template,_that.metadata,_that.isOptimistic,_that.localFilePath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _stringFromJson)  String id, @JsonKey(name: 'conversation_id', fromJson: _stringFromJson)  String conversationId, @JsonKey(name: 'tenant_id', fromJson: _nullableStringFromJson)  String? tenantId, @JsonKey(name: 'entry_type')  String entryType,  String direction, @JsonKey(name: 'sender_type')  String? senderType, @JsonKey(name: 'sender_id', fromJson: _nullableStringFromJson)  String? senderId, @JsonKey(name: 'content_type')  String contentType,  String? body, @JsonKey(name: 'template_id', fromJson: _nullableStringFromJson)  String? templateId, @JsonKey(name: 'provider_message_id')  String? providerMessageId,  String status, @JsonKey(name: 'error_message')  String? errorMessage, @JsonKey(name: 'author_user_id', fromJson: _nullableStringFromJson)  String? authorUserId, @JsonKey(name: 'author_name')  String? authorName, @JsonKey(name: 'created_by_name')  String? createdByName, @JsonKey(name: 'created_at')  String? createdAt,  ChatTemplatePayload? template,  Map<String, dynamic>? metadata, @JsonKey(includeFromJson: false, includeToJson: false)  bool isOptimistic, @JsonKey(includeFromJson: false, includeToJson: false)  String? localFilePath)  $default,) {final _that = this;
switch (_that) {
case _ChatThreadEntry():
return $default(_that.id,_that.conversationId,_that.tenantId,_that.entryType,_that.direction,_that.senderType,_that.senderId,_that.contentType,_that.body,_that.templateId,_that.providerMessageId,_that.status,_that.errorMessage,_that.authorUserId,_that.authorName,_that.createdByName,_that.createdAt,_that.template,_that.metadata,_that.isOptimistic,_that.localFilePath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _stringFromJson)  String id, @JsonKey(name: 'conversation_id', fromJson: _stringFromJson)  String conversationId, @JsonKey(name: 'tenant_id', fromJson: _nullableStringFromJson)  String? tenantId, @JsonKey(name: 'entry_type')  String entryType,  String direction, @JsonKey(name: 'sender_type')  String? senderType, @JsonKey(name: 'sender_id', fromJson: _nullableStringFromJson)  String? senderId, @JsonKey(name: 'content_type')  String contentType,  String? body, @JsonKey(name: 'template_id', fromJson: _nullableStringFromJson)  String? templateId, @JsonKey(name: 'provider_message_id')  String? providerMessageId,  String status, @JsonKey(name: 'error_message')  String? errorMessage, @JsonKey(name: 'author_user_id', fromJson: _nullableStringFromJson)  String? authorUserId, @JsonKey(name: 'author_name')  String? authorName, @JsonKey(name: 'created_by_name')  String? createdByName, @JsonKey(name: 'created_at')  String? createdAt,  ChatTemplatePayload? template,  Map<String, dynamic>? metadata, @JsonKey(includeFromJson: false, includeToJson: false)  bool isOptimistic, @JsonKey(includeFromJson: false, includeToJson: false)  String? localFilePath)?  $default,) {final _that = this;
switch (_that) {
case _ChatThreadEntry() when $default != null:
return $default(_that.id,_that.conversationId,_that.tenantId,_that.entryType,_that.direction,_that.senderType,_that.senderId,_that.contentType,_that.body,_that.templateId,_that.providerMessageId,_that.status,_that.errorMessage,_that.authorUserId,_that.authorName,_that.createdByName,_that.createdAt,_that.template,_that.metadata,_that.isOptimistic,_that.localFilePath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatThreadEntry extends ChatThreadEntry {
  const _ChatThreadEntry({@JsonKey(fromJson: _stringFromJson) required this.id, @JsonKey(name: 'conversation_id', fromJson: _stringFromJson) this.conversationId = '', @JsonKey(name: 'tenant_id', fromJson: _nullableStringFromJson) this.tenantId, @JsonKey(name: 'entry_type') this.entryType = 'message', this.direction = 'inbound', @JsonKey(name: 'sender_type') this.senderType, @JsonKey(name: 'sender_id', fromJson: _nullableStringFromJson) this.senderId, @JsonKey(name: 'content_type') this.contentType = 'text', this.body, @JsonKey(name: 'template_id', fromJson: _nullableStringFromJson) this.templateId, @JsonKey(name: 'provider_message_id') this.providerMessageId, this.status = 'sent', @JsonKey(name: 'error_message') this.errorMessage, @JsonKey(name: 'author_user_id', fromJson: _nullableStringFromJson) this.authorUserId, @JsonKey(name: 'author_name') this.authorName, @JsonKey(name: 'created_by_name') this.createdByName, @JsonKey(name: 'created_at') this.createdAt, this.template,  Map<String, dynamic>? metadata, @JsonKey(includeFromJson: false, includeToJson: false) this.isOptimistic = false, @JsonKey(includeFromJson: false, includeToJson: false) this.localFilePath}): _metadata = metadata,super._();
  factory _ChatThreadEntry.fromJson(Map<String, dynamic> json) => _$ChatThreadEntryFromJson(json);

@override@JsonKey(fromJson: _stringFromJson) final  String id;
@override@JsonKey(name: 'conversation_id', fromJson: _stringFromJson) final  String conversationId;
@override@JsonKey(name: 'tenant_id', fromJson: _nullableStringFromJson) final  String? tenantId;
@override@JsonKey(name: 'entry_type') final  String entryType;
@override@JsonKey() final  String direction;
@override@JsonKey(name: 'sender_type') final  String? senderType;
@override@JsonKey(name: 'sender_id', fromJson: _nullableStringFromJson) final  String? senderId;
@override@JsonKey(name: 'content_type') final  String contentType;
@override final  String? body;
@override@JsonKey(name: 'template_id', fromJson: _nullableStringFromJson) final  String? templateId;
@override@JsonKey(name: 'provider_message_id') final  String? providerMessageId;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'error_message') final  String? errorMessage;
@override@JsonKey(name: 'author_user_id', fromJson: _nullableStringFromJson) final  String? authorUserId;
@override@JsonKey(name: 'author_name') final  String? authorName;
@override@JsonKey(name: 'created_by_name') final  String? createdByName;
@override@JsonKey(name: 'created_at') final  String? createdAt;
@override final  ChatTemplatePayload? template;
 final  Map<String, dynamic>? _metadata;
@override Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override@JsonKey(includeFromJson: false, includeToJson: false) final  bool isOptimistic;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? localFilePath;

/// Create a copy of ChatThreadEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatThreadEntryCopyWith<_ChatThreadEntry> get copyWith => __$ChatThreadEntryCopyWithImpl<_ChatThreadEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatThreadEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatThreadEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.entryType, entryType) || other.entryType == entryType)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.senderType, senderType) || other.senderType == senderType)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.body, body) || other.body == body)&&(identical(other.templateId, templateId) || other.templateId == templateId)&&(identical(other.providerMessageId, providerMessageId) || other.providerMessageId == providerMessageId)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.authorUserId, authorUserId) || other.authorUserId == authorUserId)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.createdByName, createdByName) || other.createdByName == createdByName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.template, template) || other.template == template)&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&(identical(other.isOptimistic, isOptimistic) || other.isOptimistic == isOptimistic)&&(identical(other.localFilePath, localFilePath) || other.localFilePath == localFilePath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,conversationId,tenantId,entryType,direction,senderType,senderId,contentType,body,templateId,providerMessageId,status,errorMessage,authorUserId,authorName,createdByName,createdAt,template,const DeepCollectionEquality().hash(_metadata),isOptimistic,localFilePath]);
}

@override
String toString() {
    return 'ChatThreadEntry(id: $id, conversationId: $conversationId, tenantId: $tenantId, entryType: $entryType, direction: $direction, senderType: $senderType, senderId: $senderId, contentType: $contentType, body: $body, templateId: $templateId, providerMessageId: $providerMessageId, status: $status, errorMessage: $errorMessage, authorUserId: $authorUserId, authorName: $authorName, createdByName: $createdByName, createdAt: $createdAt, template: $template, metadata: $metadata, isOptimistic: $isOptimistic, localFilePath: $localFilePath)';
}


}

/// @nodoc
abstract mixin class _$ChatThreadEntryCopyWith<$Res> implements $ChatThreadEntryCopyWith<$Res> {
  factory _$ChatThreadEntryCopyWith(_ChatThreadEntry value, $Res Function(_ChatThreadEntry) _then) = __$ChatThreadEntryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _stringFromJson) String id,@JsonKey(name: 'conversation_id', fromJson: _stringFromJson) String conversationId,@JsonKey(name: 'tenant_id', fromJson: _nullableStringFromJson) String? tenantId,@JsonKey(name: 'entry_type') String entryType, String direction,@JsonKey(name: 'sender_type') String? senderType,@JsonKey(name: 'sender_id', fromJson: _nullableStringFromJson) String? senderId,@JsonKey(name: 'content_type') String contentType, String? body,@JsonKey(name: 'template_id', fromJson: _nullableStringFromJson) String? templateId,@JsonKey(name: 'provider_message_id') String? providerMessageId, String status,@JsonKey(name: 'error_message') String? errorMessage,@JsonKey(name: 'author_user_id', fromJson: _nullableStringFromJson) String? authorUserId,@JsonKey(name: 'author_name') String? authorName,@JsonKey(name: 'created_by_name') String? createdByName,@JsonKey(name: 'created_at') String? createdAt, ChatTemplatePayload? template, Map<String, dynamic>? metadata,@JsonKey(includeFromJson: false, includeToJson: false) bool isOptimistic,@JsonKey(includeFromJson: false, includeToJson: false) String? localFilePath
});


@override $ChatTemplatePayloadCopyWith<$Res>? get template;

}
/// @nodoc
class __$ChatThreadEntryCopyWithImpl<$Res>
    implements _$ChatThreadEntryCopyWith<$Res> {
  __$ChatThreadEntryCopyWithImpl(this._self, this._then);

  final _ChatThreadEntry _self;
  final $Res Function(_ChatThreadEntry) _then;

/// Create a copy of ChatThreadEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? conversationId = null,Object? tenantId = freezed,Object? entryType = null,Object? direction = null,Object? senderType = freezed,Object? senderId = freezed,Object? contentType = null,Object? body = freezed,Object? templateId = freezed,Object? providerMessageId = freezed,Object? status = null,Object? errorMessage = freezed,Object? authorUserId = freezed,Object? authorName = freezed,Object? createdByName = freezed,Object? createdAt = freezed,Object? template = freezed,Object? metadata = freezed,Object? isOptimistic = null,Object? localFilePath = freezed,}) {
  return _then(_ChatThreadEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as String,tenantId: freezed == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String?,entryType: null == entryType ? _self.entryType : entryType // ignore: cast_nullable_to_non_nullable
as String,direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as String,senderType: freezed == senderType ? _self.senderType : senderType // ignore: cast_nullable_to_non_nullable
as String?,senderId: freezed == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String?,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,templateId: freezed == templateId ? _self.templateId : templateId // ignore: cast_nullable_to_non_nullable
as String?,providerMessageId: freezed == providerMessageId ? _self.providerMessageId : providerMessageId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,authorUserId: freezed == authorUserId ? _self.authorUserId : authorUserId // ignore: cast_nullable_to_non_nullable
as String?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String?,createdByName: freezed == createdByName ? _self.createdByName : createdByName // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,template: freezed == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as ChatTemplatePayload?,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,isOptimistic: null == isOptimistic ? _self.isOptimistic : isOptimistic // ignore: cast_nullable_to_non_nullable
as bool,localFilePath: freezed == localFilePath ? _self.localFilePath : localFilePath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ChatThreadEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatTemplatePayloadCopyWith<$Res>? get template {
    if (_self.template == null) {
    return null;
  }

  return $ChatTemplatePayloadCopyWith<$Res>(_self.template!, (value) {
    return _then(_self.copyWith(template: value));
  });
}
}

// dart format on
