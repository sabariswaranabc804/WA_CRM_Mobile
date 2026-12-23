// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crm_pipelines_controller_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CrmPipelinesControllerState {

 List<CrmPipeline> get pipelines; List<CrmPipelinePreset> get presets; String? get selectedPipelineId; List<CrmEditableStage> get editableStages; bool get isDirty; bool get isLoading; bool get isMutating; String? get errorMessage;
/// Create a copy of CrmPipelinesControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrmPipelinesControllerStateCopyWith<CrmPipelinesControllerState> get copyWith => _$CrmPipelinesControllerStateCopyWithImpl<CrmPipelinesControllerState>(this as CrmPipelinesControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CrmPipelinesControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrmPipelinesControllerState&&const DeepCollectionEquality().equals(other.pipelines, _this.pipelines)&&const DeepCollectionEquality().equals(other.presets, _this.presets)&&(identical(other.selectedPipelineId, _this.selectedPipelineId) || other.selectedPipelineId == _this.selectedPipelineId)&&const DeepCollectionEquality().equals(other.editableStages, _this.editableStages)&&(identical(other.isDirty, _this.isDirty) || other.isDirty == _this.isDirty)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isMutating, _this.isMutating) || other.isMutating == _this.isMutating)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as CrmPipelinesControllerState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.pipelines),const DeepCollectionEquality().hash(_this.presets),_this.selectedPipelineId,const DeepCollectionEquality().hash(_this.editableStages),_this.isDirty,_this.isLoading,_this.isMutating,_this.errorMessage);
}

@override
String toString() {
  final _this = this as CrmPipelinesControllerState;
  return 'CrmPipelinesControllerState(pipelines: ${_this.pipelines}, presets: ${_this.presets}, selectedPipelineId: ${_this.selectedPipelineId}, editableStages: ${_this.editableStages}, isDirty: ${_this.isDirty}, isLoading: ${_this.isLoading}, isMutating: ${_this.isMutating}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $CrmPipelinesControllerStateCopyWith<$Res>  {
  factory $CrmPipelinesControllerStateCopyWith(CrmPipelinesControllerState value, $Res Function(CrmPipelinesControllerState) _then) = _$CrmPipelinesControllerStateCopyWithImpl;
@useResult
$Res call({
 List<CrmPipeline> pipelines, List<CrmPipelinePreset> presets, String? selectedPipelineId, List<CrmEditableStage> editableStages, bool isDirty, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class _$CrmPipelinesControllerStateCopyWithImpl<$Res>
    implements $CrmPipelinesControllerStateCopyWith<$Res> {
  _$CrmPipelinesControllerStateCopyWithImpl(this._self, this._then);

  final CrmPipelinesControllerState _self;
  final $Res Function(CrmPipelinesControllerState) _then;

/// Create a copy of CrmPipelinesControllerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pipelines = null,Object? presets = null,Object? selectedPipelineId = freezed,Object? editableStages = null,Object? isDirty = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(CrmPipelinesControllerState(
pipelines: null == pipelines ? _self.pipelines : pipelines // ignore: cast_nullable_to_non_nullable
as List<CrmPipeline>,presets: null == presets ? _self.presets : presets // ignore: cast_nullable_to_non_nullable
as List<CrmPipelinePreset>,selectedPipelineId: freezed == selectedPipelineId ? _self.selectedPipelineId : selectedPipelineId // ignore: cast_nullable_to_non_nullable
as String?,editableStages: null == editableStages ? _self.editableStages : editableStages // ignore: cast_nullable_to_non_nullable
as List<CrmEditableStage>,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CrmPipelinesControllerState].
extension CrmPipelinesControllerStatePatterns on CrmPipelinesControllerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrmPipelinesControllerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrmPipelinesControllerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrmPipelinesControllerState value)  $default,){
final _that = this;
switch (_that) {
case _CrmPipelinesControllerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrmPipelinesControllerState value)?  $default,){
final _that = this;
switch (_that) {
case _CrmPipelinesControllerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CrmPipeline> pipelines,  List<CrmPipelinePreset> presets,  String? selectedPipelineId,  List<CrmEditableStage> editableStages,  bool isDirty,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrmPipelinesControllerState() when $default != null:
return $default(_that.pipelines,_that.presets,_that.selectedPipelineId,_that.editableStages,_that.isDirty,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CrmPipeline> pipelines,  List<CrmPipelinePreset> presets,  String? selectedPipelineId,  List<CrmEditableStage> editableStages,  bool isDirty,  bool isLoading,  bool isMutating,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CrmPipelinesControllerState():
return $default(_that.pipelines,_that.presets,_that.selectedPipelineId,_that.editableStages,_that.isDirty,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CrmPipeline> pipelines,  List<CrmPipelinePreset> presets,  String? selectedPipelineId,  List<CrmEditableStage> editableStages,  bool isDirty,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CrmPipelinesControllerState() when $default != null:
return $default(_that.pipelines,_that.presets,_that.selectedPipelineId,_that.editableStages,_that.isDirty,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CrmPipelinesControllerState extends CrmPipelinesControllerState {
  const _CrmPipelinesControllerState({ List<CrmPipeline> pipelines = const [],  List<CrmPipelinePreset> presets = const [], this.selectedPipelineId,  List<CrmEditableStage> editableStages = const [], this.isDirty = false, this.isLoading = true, this.isMutating = false, this.errorMessage}): _pipelines = pipelines,_presets = presets,_editableStages = editableStages,super._();
  

 final  List<CrmPipeline> _pipelines;
@override@JsonKey() List<CrmPipeline> get pipelines {
  if (_pipelines is EqualUnmodifiableListView) return _pipelines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pipelines);
}

 final  List<CrmPipelinePreset> _presets;
@override@JsonKey() List<CrmPipelinePreset> get presets {
  if (_presets is EqualUnmodifiableListView) return _presets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_presets);
}

@override final  String? selectedPipelineId;
 final  List<CrmEditableStage> _editableStages;
@override@JsonKey() List<CrmEditableStage> get editableStages {
  if (_editableStages is EqualUnmodifiableListView) return _editableStages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_editableStages);
}

@override@JsonKey() final  bool isDirty;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isMutating;
@override final  String? errorMessage;

/// Create a copy of CrmPipelinesControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrmPipelinesControllerStateCopyWith<_CrmPipelinesControllerState> get copyWith => __$CrmPipelinesControllerStateCopyWithImpl<_CrmPipelinesControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrmPipelinesControllerState&&const DeepCollectionEquality().equals(other.pipelines, _pipelines)&&const DeepCollectionEquality().equals(other.presets, _presets)&&(identical(other.selectedPipelineId, selectedPipelineId) || other.selectedPipelineId == selectedPipelineId)&&const DeepCollectionEquality().equals(other.editableStages, _editableStages)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_pipelines),const DeepCollectionEquality().hash(_presets),selectedPipelineId,const DeepCollectionEquality().hash(_editableStages),isDirty,isLoading,isMutating,errorMessage);
}

@override
String toString() {
    return 'CrmPipelinesControllerState(pipelines: $pipelines, presets: $presets, selectedPipelineId: $selectedPipelineId, editableStages: $editableStages, isDirty: $isDirty, isLoading: $isLoading, isMutating: $isMutating, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CrmPipelinesControllerStateCopyWith<$Res> implements $CrmPipelinesControllerStateCopyWith<$Res> {
  factory _$CrmPipelinesControllerStateCopyWith(_CrmPipelinesControllerState value, $Res Function(_CrmPipelinesControllerState) _then) = __$CrmPipelinesControllerStateCopyWithImpl;
@override @useResult
$Res call({
 List<CrmPipeline> pipelines, List<CrmPipelinePreset> presets, String? selectedPipelineId, List<CrmEditableStage> editableStages, bool isDirty, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class __$CrmPipelinesControllerStateCopyWithImpl<$Res>
    implements _$CrmPipelinesControllerStateCopyWith<$Res> {
  __$CrmPipelinesControllerStateCopyWithImpl(this._self, this._then);

  final _CrmPipelinesControllerState _self;
  final $Res Function(_CrmPipelinesControllerState) _then;

/// Create a copy of CrmPipelinesControllerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pipelines = null,Object? presets = null,Object? selectedPipelineId = freezed,Object? editableStages = null,Object? isDirty = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(_CrmPipelinesControllerState(
pipelines: null == pipelines ? _self._pipelines : pipelines // ignore: cast_nullable_to_non_nullable
as List<CrmPipeline>,presets: null == presets ? _self._presets : presets // ignore: cast_nullable_to_non_nullable
as List<CrmPipelinePreset>,selectedPipelineId: freezed == selectedPipelineId ? _self.selectedPipelineId : selectedPipelineId // ignore: cast_nullable_to_non_nullable
as String?,editableStages: null == editableStages ? _self._editableStages : editableStages // ignore: cast_nullable_to_non_nullable
as List<CrmEditableStage>,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
