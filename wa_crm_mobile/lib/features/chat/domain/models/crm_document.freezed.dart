// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crm_document.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CrmDocument {

@JsonKey(readValue: _readId) String get id;@JsonKey(readValue: _readName) String get name;@JsonKey(readValue: _readUrl) String? get url;@JsonKey(name: 'mime_type') String? get mimeType;@JsonKey(name: 'file_size', fromJson: asIntOrNull) int? get sizeBytes;@JsonKey(name: 'created_at') String? get createdAt;
/// Create a copy of CrmDocument
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrmDocumentCopyWith<CrmDocument> get copyWith => _$CrmDocumentCopyWithImpl<CrmDocument>(this as CrmDocument, _$identity);

  /// Serializes this CrmDocument to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrmDocument;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrmDocument&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.sizeBytes, _this.sizeBytes) || other.sizeBytes == _this.sizeBytes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrmDocument;
  return Object.hash(runtimeType,_this.id,_this.name,_this.url,_this.mimeType,_this.sizeBytes,_this.createdAt);
}

@override
String toString() {
  final _this = this as CrmDocument;
  return 'CrmDocument(id: ${_this.id}, name: ${_this.name}, url: ${_this.url}, mimeType: ${_this.mimeType}, sizeBytes: ${_this.sizeBytes}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $CrmDocumentCopyWith<$Res>  {
  factory $CrmDocumentCopyWith(CrmDocument value, $Res Function(CrmDocument) _then) = _$CrmDocumentCopyWithImpl;
@useResult
$Res call({
@JsonKey(readValue: _readId) String id,@JsonKey(readValue: _readName) String name,@JsonKey(readValue: _readUrl) String? url,@JsonKey(name: 'mime_type') String? mimeType,@JsonKey(name: 'file_size', fromJson: asIntOrNull) int? sizeBytes,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class _$CrmDocumentCopyWithImpl<$Res>
    implements $CrmDocumentCopyWith<$Res> {
  _$CrmDocumentCopyWithImpl(this._self, this._then);

  final CrmDocument _self;
  final $Res Function(CrmDocument) _then;

/// Create a copy of CrmDocument
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? url = freezed,Object? mimeType = freezed,Object? sizeBytes = freezed,Object? createdAt = freezed,}) {
  return _then(CrmDocument(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CrmDocument].
extension CrmDocumentPatterns on CrmDocument {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrmDocument value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrmDocument() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrmDocument value)  $default,){
final _that = this;
switch (_that) {
case _CrmDocument():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrmDocument value)?  $default,){
final _that = this;
switch (_that) {
case _CrmDocument() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(readValue: _readId)  String id, @JsonKey(readValue: _readName)  String name, @JsonKey(readValue: _readUrl)  String? url, @JsonKey(name: 'mime_type')  String? mimeType, @JsonKey(name: 'file_size', fromJson: asIntOrNull)  int? sizeBytes, @JsonKey(name: 'created_at')  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrmDocument() when $default != null:
return $default(_that.id,_that.name,_that.url,_that.mimeType,_that.sizeBytes,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(readValue: _readId)  String id, @JsonKey(readValue: _readName)  String name, @JsonKey(readValue: _readUrl)  String? url, @JsonKey(name: 'mime_type')  String? mimeType, @JsonKey(name: 'file_size', fromJson: asIntOrNull)  int? sizeBytes, @JsonKey(name: 'created_at')  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _CrmDocument():
return $default(_that.id,_that.name,_that.url,_that.mimeType,_that.sizeBytes,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(readValue: _readId)  String id, @JsonKey(readValue: _readName)  String name, @JsonKey(readValue: _readUrl)  String? url, @JsonKey(name: 'mime_type')  String? mimeType, @JsonKey(name: 'file_size', fromJson: asIntOrNull)  int? sizeBytes, @JsonKey(name: 'created_at')  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _CrmDocument() when $default != null:
return $default(_that.id,_that.name,_that.url,_that.mimeType,_that.sizeBytes,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrmDocument implements CrmDocument {
  const _CrmDocument({@JsonKey(readValue: _readId) this.id = '', @JsonKey(readValue: _readName) this.name = 'CRM Document', @JsonKey(readValue: _readUrl) this.url, @JsonKey(name: 'mime_type') this.mimeType, @JsonKey(name: 'file_size', fromJson: asIntOrNull) this.sizeBytes, @JsonKey(name: 'created_at') this.createdAt});
  factory _CrmDocument.fromJson(Map<String, dynamic> json) => _$CrmDocumentFromJson(json);

@override@JsonKey(readValue: _readId) final  String id;
@override@JsonKey(readValue: _readName) final  String name;
@override@JsonKey(readValue: _readUrl) final  String? url;
@override@JsonKey(name: 'mime_type') final  String? mimeType;
@override@JsonKey(name: 'file_size', fromJson: asIntOrNull) final  int? sizeBytes;
@override@JsonKey(name: 'created_at') final  String? createdAt;

/// Create a copy of CrmDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrmDocumentCopyWith<_CrmDocument> get copyWith => __$CrmDocumentCopyWithImpl<_CrmDocument>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrmDocumentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrmDocument&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,url,mimeType,sizeBytes,createdAt);
}

@override
String toString() {
    return 'CrmDocument(id: $id, name: $name, url: $url, mimeType: $mimeType, sizeBytes: $sizeBytes, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$CrmDocumentCopyWith<$Res> implements $CrmDocumentCopyWith<$Res> {
  factory _$CrmDocumentCopyWith(_CrmDocument value, $Res Function(_CrmDocument) _then) = __$CrmDocumentCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(readValue: _readId) String id,@JsonKey(readValue: _readName) String name,@JsonKey(readValue: _readUrl) String? url,@JsonKey(name: 'mime_type') String? mimeType,@JsonKey(name: 'file_size', fromJson: asIntOrNull) int? sizeBytes,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class __$CrmDocumentCopyWithImpl<$Res>
    implements _$CrmDocumentCopyWith<$Res> {
  __$CrmDocumentCopyWithImpl(this._self, this._then);

  final _CrmDocument _self;
  final $Res Function(_CrmDocument) _then;

/// Create a copy of CrmDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? url = freezed,Object? mimeType = freezed,Object? sizeBytes = freezed,Object? createdAt = freezed,}) {
  return _then(_CrmDocument(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
