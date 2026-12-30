// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crm_deal_detail_controller_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CrmDealDetailControllerState {

 CrmDeal? get deal; CrmPipeline? get pipeline; List<CrmLeadOwnerOption> get owners; List<CrmDealActivity> get activities; List<CrmDealTask> get tasks; List<CrmMeetingItem> get meetings; List<CrmDocumentItem> get documents; bool get isLoading; bool get isMutating; String? get errorMessage;
/// Create a copy of CrmDealDetailControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrmDealDetailControllerStateCopyWith<CrmDealDetailControllerState> get copyWith => _$CrmDealDetailControllerStateCopyWithImpl<CrmDealDetailControllerState>(this as CrmDealDetailControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CrmDealDetailControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrmDealDetailControllerState&&(identical(other.deal, _this.deal) || other.deal == _this.deal)&&(identical(other.pipeline, _this.pipeline) || other.pipeline == _this.pipeline)&&const DeepCollectionEquality().equals(other.owners, _this.owners)&&const DeepCollectionEquality().equals(other.activities, _this.activities)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks)&&const DeepCollectionEquality().equals(other.meetings, _this.meetings)&&const DeepCollectionEquality().equals(other.documents, _this.documents)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isMutating, _this.isMutating) || other.isMutating == _this.isMutating)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as CrmDealDetailControllerState;
  return Object.hash(runtimeType,_this.deal,_this.pipeline,const DeepCollectionEquality().hash(_this.owners),const DeepCollectionEquality().hash(_this.activities),const DeepCollectionEquality().hash(_this.tasks),const DeepCollectionEquality().hash(_this.meetings),const DeepCollectionEquality().hash(_this.documents),_this.isLoading,_this.isMutating,_this.errorMessage);
}

@override
String toString() {
  final _this = this as CrmDealDetailControllerState;
  return 'CrmDealDetailControllerState(deal: ${_this.deal}, pipeline: ${_this.pipeline}, owners: ${_this.owners}, activities: ${_this.activities}, tasks: ${_this.tasks}, meetings: ${_this.meetings}, documents: ${_this.documents}, isLoading: ${_this.isLoading}, isMutating: ${_this.isMutating}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $CrmDealDetailControllerStateCopyWith<$Res>  {
  factory $CrmDealDetailControllerStateCopyWith(CrmDealDetailControllerState value, $Res Function(CrmDealDetailControllerState) _then) = _$CrmDealDetailControllerStateCopyWithImpl;
@useResult
$Res call({
 CrmDeal? deal, CrmPipeline? pipeline, List<CrmLeadOwnerOption> owners, List<CrmDealActivity> activities, List<CrmDealTask> tasks, List<CrmMeetingItem> meetings, List<CrmDocumentItem> documents, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class _$CrmDealDetailControllerStateCopyWithImpl<$Res>
    implements $CrmDealDetailControllerStateCopyWith<$Res> {
  _$CrmDealDetailControllerStateCopyWithImpl(this._self, this._then);

  final CrmDealDetailControllerState _self;
  final $Res Function(CrmDealDetailControllerState) _then;

/// Create a copy of CrmDealDetailControllerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deal = freezed,Object? pipeline = freezed,Object? owners = null,Object? activities = null,Object? tasks = null,Object? meetings = null,Object? documents = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(CrmDealDetailControllerState(
deal: freezed == deal ? _self.deal : deal // ignore: cast_nullable_to_non_nullable
as CrmDeal?,pipeline: freezed == pipeline ? _self.pipeline : pipeline // ignore: cast_nullable_to_non_nullable
as CrmPipeline?,owners: null == owners ? _self.owners : owners // ignore: cast_nullable_to_non_nullable
as List<CrmLeadOwnerOption>,activities: null == activities ? _self.activities : activities // ignore: cast_nullable_to_non_nullable
as List<CrmDealActivity>,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<CrmDealTask>,meetings: null == meetings ? _self.meetings : meetings // ignore: cast_nullable_to_non_nullable
as List<CrmMeetingItem>,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<CrmDocumentItem>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CrmDealDetailControllerState].
extension CrmDealDetailControllerStatePatterns on CrmDealDetailControllerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrmDealDetailControllerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrmDealDetailControllerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrmDealDetailControllerState value)  $default,){
final _that = this;
switch (_that) {
case _CrmDealDetailControllerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrmDealDetailControllerState value)?  $default,){
final _that = this;
switch (_that) {
case _CrmDealDetailControllerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CrmDeal? deal,  CrmPipeline? pipeline,  List<CrmLeadOwnerOption> owners,  List<CrmDealActivity> activities,  List<CrmDealTask> tasks,  List<CrmMeetingItem> meetings,  List<CrmDocumentItem> documents,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrmDealDetailControllerState() when $default != null:
return $default(_that.deal,_that.pipeline,_that.owners,_that.activities,_that.tasks,_that.meetings,_that.documents,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CrmDeal? deal,  CrmPipeline? pipeline,  List<CrmLeadOwnerOption> owners,  List<CrmDealActivity> activities,  List<CrmDealTask> tasks,  List<CrmMeetingItem> meetings,  List<CrmDocumentItem> documents,  bool isLoading,  bool isMutating,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CrmDealDetailControllerState():
return $default(_that.deal,_that.pipeline,_that.owners,_that.activities,_that.tasks,_that.meetings,_that.documents,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CrmDeal? deal,  CrmPipeline? pipeline,  List<CrmLeadOwnerOption> owners,  List<CrmDealActivity> activities,  List<CrmDealTask> tasks,  List<CrmMeetingItem> meetings,  List<CrmDocumentItem> documents,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CrmDealDetailControllerState() when $default != null:
return $default(_that.deal,_that.pipeline,_that.owners,_that.activities,_that.tasks,_that.meetings,_that.documents,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CrmDealDetailControllerState extends CrmDealDetailControllerState {
  const _CrmDealDetailControllerState({this.deal, this.pipeline,  List<CrmLeadOwnerOption> owners = const [],  List<CrmDealActivity> activities = const [],  List<CrmDealTask> tasks = const [],  List<CrmMeetingItem> meetings = const [],  List<CrmDocumentItem> documents = const [], this.isLoading = true, this.isMutating = false, this.errorMessage}): _owners = owners,_activities = activities,_tasks = tasks,_meetings = meetings,_documents = documents,super._();
  

@override final  CrmDeal? deal;
@override final  CrmPipeline? pipeline;
 final  List<CrmLeadOwnerOption> _owners;
@override@JsonKey() List<CrmLeadOwnerOption> get owners {
  if (_owners is EqualUnmodifiableListView) return _owners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_owners);
}

 final  List<CrmDealActivity> _activities;
@override@JsonKey() List<CrmDealActivity> get activities {
  if (_activities is EqualUnmodifiableListView) return _activities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activities);
}

 final  List<CrmDealTask> _tasks;
@override@JsonKey() List<CrmDealTask> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

 final  List<CrmMeetingItem> _meetings;
@override@JsonKey() List<CrmMeetingItem> get meetings {
  if (_meetings is EqualUnmodifiableListView) return _meetings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meetings);
}

 final  List<CrmDocumentItem> _documents;
@override@JsonKey() List<CrmDocumentItem> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isMutating;
@override final  String? errorMessage;

/// Create a copy of CrmDealDetailControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrmDealDetailControllerStateCopyWith<_CrmDealDetailControllerState> get copyWith => __$CrmDealDetailControllerStateCopyWithImpl<_CrmDealDetailControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrmDealDetailControllerState&&(identical(other.deal, deal) || other.deal == deal)&&(identical(other.pipeline, pipeline) || other.pipeline == pipeline)&&const DeepCollectionEquality().equals(other.owners, _owners)&&const DeepCollectionEquality().equals(other.activities, _activities)&&const DeepCollectionEquality().equals(other.tasks, _tasks)&&const DeepCollectionEquality().equals(other.meetings, _meetings)&&const DeepCollectionEquality().equals(other.documents, _documents)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,deal,pipeline,const DeepCollectionEquality().hash(_owners),const DeepCollectionEquality().hash(_activities),const DeepCollectionEquality().hash(_tasks),const DeepCollectionEquality().hash(_meetings),const DeepCollectionEquality().hash(_documents),isLoading,isMutating,errorMessage);
}

@override
String toString() {
    return 'CrmDealDetailControllerState(deal: $deal, pipeline: $pipeline, owners: $owners, activities: $activities, tasks: $tasks, meetings: $meetings, documents: $documents, isLoading: $isLoading, isMutating: $isMutating, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CrmDealDetailControllerStateCopyWith<$Res> implements $CrmDealDetailControllerStateCopyWith<$Res> {
  factory _$CrmDealDetailControllerStateCopyWith(_CrmDealDetailControllerState value, $Res Function(_CrmDealDetailControllerState) _then) = __$CrmDealDetailControllerStateCopyWithImpl;
@override @useResult
$Res call({
 CrmDeal? deal, CrmPipeline? pipeline, List<CrmLeadOwnerOption> owners, List<CrmDealActivity> activities, List<CrmDealTask> tasks, List<CrmMeetingItem> meetings, List<CrmDocumentItem> documents, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class __$CrmDealDetailControllerStateCopyWithImpl<$Res>
    implements _$CrmDealDetailControllerStateCopyWith<$Res> {
  __$CrmDealDetailControllerStateCopyWithImpl(this._self, this._then);

  final _CrmDealDetailControllerState _self;
  final $Res Function(_CrmDealDetailControllerState) _then;

/// Create a copy of CrmDealDetailControllerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deal = freezed,Object? pipeline = freezed,Object? owners = null,Object? activities = null,Object? tasks = null,Object? meetings = null,Object? documents = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(_CrmDealDetailControllerState(
deal: freezed == deal ? _self.deal : deal // ignore: cast_nullable_to_non_nullable
as CrmDeal?,pipeline: freezed == pipeline ? _self.pipeline : pipeline // ignore: cast_nullable_to_non_nullable
as CrmPipeline?,owners: null == owners ? _self._owners : owners // ignore: cast_nullable_to_non_nullable
as List<CrmLeadOwnerOption>,activities: null == activities ? _self._activities : activities // ignore: cast_nullable_to_non_nullable
as List<CrmDealActivity>,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<CrmDealTask>,meetings: null == meetings ? _self._meetings : meetings // ignore: cast_nullable_to_non_nullable
as List<CrmMeetingItem>,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<CrmDocumentItem>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
