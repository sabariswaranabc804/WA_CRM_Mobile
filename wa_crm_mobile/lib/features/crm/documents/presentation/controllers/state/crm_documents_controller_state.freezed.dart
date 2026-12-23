// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crm_documents_controller_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CrmDocumentsControllerState {

 List<CrmDocumentItem> get documents; CrmDocumentStats? get stats; List<String> get tags; String get category; String get relatedType; String get uploadedBy; String get selectedTag; String get searchQuery; bool get isLoading; bool get isMutating; String? get errorMessage;
/// Create a copy of CrmDocumentsControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrmDocumentsControllerStateCopyWith<CrmDocumentsControllerState> get copyWith => _$CrmDocumentsControllerStateCopyWithImpl<CrmDocumentsControllerState>(this as CrmDocumentsControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CrmDocumentsControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrmDocumentsControllerState&&const DeepCollectionEquality().equals(other.documents, _this.documents)&&(identical(other.stats, _this.stats) || other.stats == _this.stats)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.relatedType, _this.relatedType) || other.relatedType == _this.relatedType)&&(identical(other.uploadedBy, _this.uploadedBy) || other.uploadedBy == _this.uploadedBy)&&(identical(other.selectedTag, _this.selectedTag) || other.selectedTag == _this.selectedTag)&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isMutating, _this.isMutating) || other.isMutating == _this.isMutating)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as CrmDocumentsControllerState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.documents),_this.stats,const DeepCollectionEquality().hash(_this.tags),_this.category,_this.relatedType,_this.uploadedBy,_this.selectedTag,_this.searchQuery,_this.isLoading,_this.isMutating,_this.errorMessage);
}

@override
String toString() {
  final _this = this as CrmDocumentsControllerState;
  return 'CrmDocumentsControllerState(documents: ${_this.documents}, stats: ${_this.stats}, tags: ${_this.tags}, category: ${_this.category}, relatedType: ${_this.relatedType}, uploadedBy: ${_this.uploadedBy}, selectedTag: ${_this.selectedTag}, searchQuery: ${_this.searchQuery}, isLoading: ${_this.isLoading}, isMutating: ${_this.isMutating}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $CrmDocumentsControllerStateCopyWith<$Res>  {
  factory $CrmDocumentsControllerStateCopyWith(CrmDocumentsControllerState value, $Res Function(CrmDocumentsControllerState) _then) = _$CrmDocumentsControllerStateCopyWithImpl;
@useResult
$Res call({
 List<CrmDocumentItem> documents, CrmDocumentStats? stats, List<String> tags, String category, String relatedType, String uploadedBy, String selectedTag, String searchQuery, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class _$CrmDocumentsControllerStateCopyWithImpl<$Res>
    implements $CrmDocumentsControllerStateCopyWith<$Res> {
  _$CrmDocumentsControllerStateCopyWithImpl(this._self, this._then);

  final CrmDocumentsControllerState _self;
  final $Res Function(CrmDocumentsControllerState) _then;

/// Create a copy of CrmDocumentsControllerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documents = null,Object? stats = freezed,Object? tags = null,Object? category = null,Object? relatedType = null,Object? uploadedBy = null,Object? selectedTag = null,Object? searchQuery = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(CrmDocumentsControllerState(
documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<CrmDocumentItem>,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as CrmDocumentStats?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,relatedType: null == relatedType ? _self.relatedType : relatedType // ignore: cast_nullable_to_non_nullable
as String,uploadedBy: null == uploadedBy ? _self.uploadedBy : uploadedBy // ignore: cast_nullable_to_non_nullable
as String,selectedTag: null == selectedTag ? _self.selectedTag : selectedTag // ignore: cast_nullable_to_non_nullable
as String,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CrmDocumentsControllerState].
extension CrmDocumentsControllerStatePatterns on CrmDocumentsControllerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrmDocumentsControllerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrmDocumentsControllerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrmDocumentsControllerState value)  $default,){
final _that = this;
switch (_that) {
case _CrmDocumentsControllerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrmDocumentsControllerState value)?  $default,){
final _that = this;
switch (_that) {
case _CrmDocumentsControllerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CrmDocumentItem> documents,  CrmDocumentStats? stats,  List<String> tags,  String category,  String relatedType,  String uploadedBy,  String selectedTag,  String searchQuery,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrmDocumentsControllerState() when $default != null:
return $default(_that.documents,_that.stats,_that.tags,_that.category,_that.relatedType,_that.uploadedBy,_that.selectedTag,_that.searchQuery,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CrmDocumentItem> documents,  CrmDocumentStats? stats,  List<String> tags,  String category,  String relatedType,  String uploadedBy,  String selectedTag,  String searchQuery,  bool isLoading,  bool isMutating,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CrmDocumentsControllerState():
return $default(_that.documents,_that.stats,_that.tags,_that.category,_that.relatedType,_that.uploadedBy,_that.selectedTag,_that.searchQuery,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CrmDocumentItem> documents,  CrmDocumentStats? stats,  List<String> tags,  String category,  String relatedType,  String uploadedBy,  String selectedTag,  String searchQuery,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CrmDocumentsControllerState() when $default != null:
return $default(_that.documents,_that.stats,_that.tags,_that.category,_that.relatedType,_that.uploadedBy,_that.selectedTag,_that.searchQuery,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CrmDocumentsControllerState extends CrmDocumentsControllerState {
  const _CrmDocumentsControllerState({ List<CrmDocumentItem> documents = const [], this.stats,  List<String> tags = const [], this.category = 'all', this.relatedType = 'all', this.uploadedBy = 'all', this.selectedTag = 'all', this.searchQuery = '', this.isLoading = true, this.isMutating = false, this.errorMessage}): _documents = documents,_tags = tags,super._();
  

 final  List<CrmDocumentItem> _documents;
@override@JsonKey() List<CrmDocumentItem> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}

@override final  CrmDocumentStats? stats;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  String category;
@override@JsonKey() final  String relatedType;
@override@JsonKey() final  String uploadedBy;
@override@JsonKey() final  String selectedTag;
@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isMutating;
@override final  String? errorMessage;

/// Create a copy of CrmDocumentsControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrmDocumentsControllerStateCopyWith<_CrmDocumentsControllerState> get copyWith => __$CrmDocumentsControllerStateCopyWithImpl<_CrmDocumentsControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrmDocumentsControllerState&&const DeepCollectionEquality().equals(other.documents, _documents)&&(identical(other.stats, stats) || other.stats == stats)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.category, category) || other.category == category)&&(identical(other.relatedType, relatedType) || other.relatedType == relatedType)&&(identical(other.uploadedBy, uploadedBy) || other.uploadedBy == uploadedBy)&&(identical(other.selectedTag, selectedTag) || other.selectedTag == selectedTag)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_documents),stats,const DeepCollectionEquality().hash(_tags),category,relatedType,uploadedBy,selectedTag,searchQuery,isLoading,isMutating,errorMessage);
}

@override
String toString() {
    return 'CrmDocumentsControllerState(documents: $documents, stats: $stats, tags: $tags, category: $category, relatedType: $relatedType, uploadedBy: $uploadedBy, selectedTag: $selectedTag, searchQuery: $searchQuery, isLoading: $isLoading, isMutating: $isMutating, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CrmDocumentsControllerStateCopyWith<$Res> implements $CrmDocumentsControllerStateCopyWith<$Res> {
  factory _$CrmDocumentsControllerStateCopyWith(_CrmDocumentsControllerState value, $Res Function(_CrmDocumentsControllerState) _then) = __$CrmDocumentsControllerStateCopyWithImpl;
@override @useResult
$Res call({
 List<CrmDocumentItem> documents, CrmDocumentStats? stats, List<String> tags, String category, String relatedType, String uploadedBy, String selectedTag, String searchQuery, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class __$CrmDocumentsControllerStateCopyWithImpl<$Res>
    implements _$CrmDocumentsControllerStateCopyWith<$Res> {
  __$CrmDocumentsControllerStateCopyWithImpl(this._self, this._then);

  final _CrmDocumentsControllerState _self;
  final $Res Function(_CrmDocumentsControllerState) _then;

/// Create a copy of CrmDocumentsControllerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documents = null,Object? stats = freezed,Object? tags = null,Object? category = null,Object? relatedType = null,Object? uploadedBy = null,Object? selectedTag = null,Object? searchQuery = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(_CrmDocumentsControllerState(
documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<CrmDocumentItem>,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as CrmDocumentStats?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,relatedType: null == relatedType ? _self.relatedType : relatedType // ignore: cast_nullable_to_non_nullable
as String,uploadedBy: null == uploadedBy ? _self.uploadedBy : uploadedBy // ignore: cast_nullable_to_non_nullable
as String,selectedTag: null == selectedTag ? _self.selectedTag : selectedTag // ignore: cast_nullable_to_non_nullable
as String,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
