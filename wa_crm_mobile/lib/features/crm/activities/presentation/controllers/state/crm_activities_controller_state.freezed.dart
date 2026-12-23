// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crm_activities_controller_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CrmActivitiesControllerState {

 int get tabIndex; String get taskView; String? get taskTypeFilter; String? get taskOwnerFilter; String get taskSearch; bool get upcomingMeetings; String get callKindFilter; String? get callDirectionFilter; String get callSearch; List<CrmTaskItem> get tasks; CrmTasksSummary? get tasksSummary; List<CrmMeetingItem> get meetings; List<CrmCallItem> get calls; List<CrmLeadOwnerOption> get owners; List<CrmDeal> get openDeals; bool get isLoading; bool get isMutating; String? get errorMessage;
/// Create a copy of CrmActivitiesControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrmActivitiesControllerStateCopyWith<CrmActivitiesControllerState> get copyWith => _$CrmActivitiesControllerStateCopyWithImpl<CrmActivitiesControllerState>(this as CrmActivitiesControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CrmActivitiesControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrmActivitiesControllerState&&(identical(other.tabIndex, _this.tabIndex) || other.tabIndex == _this.tabIndex)&&(identical(other.taskView, _this.taskView) || other.taskView == _this.taskView)&&(identical(other.taskTypeFilter, _this.taskTypeFilter) || other.taskTypeFilter == _this.taskTypeFilter)&&(identical(other.taskOwnerFilter, _this.taskOwnerFilter) || other.taskOwnerFilter == _this.taskOwnerFilter)&&(identical(other.taskSearch, _this.taskSearch) || other.taskSearch == _this.taskSearch)&&(identical(other.upcomingMeetings, _this.upcomingMeetings) || other.upcomingMeetings == _this.upcomingMeetings)&&(identical(other.callKindFilter, _this.callKindFilter) || other.callKindFilter == _this.callKindFilter)&&(identical(other.callDirectionFilter, _this.callDirectionFilter) || other.callDirectionFilter == _this.callDirectionFilter)&&(identical(other.callSearch, _this.callSearch) || other.callSearch == _this.callSearch)&&const DeepCollectionEquality().equals(other.tasks, _this.tasks)&&(identical(other.tasksSummary, _this.tasksSummary) || other.tasksSummary == _this.tasksSummary)&&const DeepCollectionEquality().equals(other.meetings, _this.meetings)&&const DeepCollectionEquality().equals(other.calls, _this.calls)&&const DeepCollectionEquality().equals(other.owners, _this.owners)&&const DeepCollectionEquality().equals(other.openDeals, _this.openDeals)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isMutating, _this.isMutating) || other.isMutating == _this.isMutating)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as CrmActivitiesControllerState;
  return Object.hash(runtimeType,_this.tabIndex,_this.taskView,_this.taskTypeFilter,_this.taskOwnerFilter,_this.taskSearch,_this.upcomingMeetings,_this.callKindFilter,_this.callDirectionFilter,_this.callSearch,const DeepCollectionEquality().hash(_this.tasks),_this.tasksSummary,const DeepCollectionEquality().hash(_this.meetings),const DeepCollectionEquality().hash(_this.calls),const DeepCollectionEquality().hash(_this.owners),const DeepCollectionEquality().hash(_this.openDeals),_this.isLoading,_this.isMutating,_this.errorMessage);
}

@override
String toString() {
  final _this = this as CrmActivitiesControllerState;
  return 'CrmActivitiesControllerState(tabIndex: ${_this.tabIndex}, taskView: ${_this.taskView}, taskTypeFilter: ${_this.taskTypeFilter}, taskOwnerFilter: ${_this.taskOwnerFilter}, taskSearch: ${_this.taskSearch}, upcomingMeetings: ${_this.upcomingMeetings}, callKindFilter: ${_this.callKindFilter}, callDirectionFilter: ${_this.callDirectionFilter}, callSearch: ${_this.callSearch}, tasks: ${_this.tasks}, tasksSummary: ${_this.tasksSummary}, meetings: ${_this.meetings}, calls: ${_this.calls}, owners: ${_this.owners}, openDeals: ${_this.openDeals}, isLoading: ${_this.isLoading}, isMutating: ${_this.isMutating}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $CrmActivitiesControllerStateCopyWith<$Res>  {
  factory $CrmActivitiesControllerStateCopyWith(CrmActivitiesControllerState value, $Res Function(CrmActivitiesControllerState) _then) = _$CrmActivitiesControllerStateCopyWithImpl;
@useResult
$Res call({
 int tabIndex, String taskView, String? taskTypeFilter, String? taskOwnerFilter, String taskSearch, bool upcomingMeetings, String callKindFilter, String? callDirectionFilter, String callSearch, List<CrmTaskItem> tasks, CrmTasksSummary? tasksSummary, List<CrmMeetingItem> meetings, List<CrmCallItem> calls, List<CrmLeadOwnerOption> owners, List<CrmDeal> openDeals, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class _$CrmActivitiesControllerStateCopyWithImpl<$Res>
    implements $CrmActivitiesControllerStateCopyWith<$Res> {
  _$CrmActivitiesControllerStateCopyWithImpl(this._self, this._then);

  final CrmActivitiesControllerState _self;
  final $Res Function(CrmActivitiesControllerState) _then;

/// Create a copy of CrmActivitiesControllerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tabIndex = null,Object? taskView = null,Object? taskTypeFilter = freezed,Object? taskOwnerFilter = freezed,Object? taskSearch = null,Object? upcomingMeetings = null,Object? callKindFilter = null,Object? callDirectionFilter = freezed,Object? callSearch = null,Object? tasks = null,Object? tasksSummary = freezed,Object? meetings = null,Object? calls = null,Object? owners = null,Object? openDeals = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(CrmActivitiesControllerState(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,taskView: null == taskView ? _self.taskView : taskView // ignore: cast_nullable_to_non_nullable
as String,taskTypeFilter: freezed == taskTypeFilter ? _self.taskTypeFilter : taskTypeFilter // ignore: cast_nullable_to_non_nullable
as String?,taskOwnerFilter: freezed == taskOwnerFilter ? _self.taskOwnerFilter : taskOwnerFilter // ignore: cast_nullable_to_non_nullable
as String?,taskSearch: null == taskSearch ? _self.taskSearch : taskSearch // ignore: cast_nullable_to_non_nullable
as String,upcomingMeetings: null == upcomingMeetings ? _self.upcomingMeetings : upcomingMeetings // ignore: cast_nullable_to_non_nullable
as bool,callKindFilter: null == callKindFilter ? _self.callKindFilter : callKindFilter // ignore: cast_nullable_to_non_nullable
as String,callDirectionFilter: freezed == callDirectionFilter ? _self.callDirectionFilter : callDirectionFilter // ignore: cast_nullable_to_non_nullable
as String?,callSearch: null == callSearch ? _self.callSearch : callSearch // ignore: cast_nullable_to_non_nullable
as String,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<CrmTaskItem>,tasksSummary: freezed == tasksSummary ? _self.tasksSummary : tasksSummary // ignore: cast_nullable_to_non_nullable
as CrmTasksSummary?,meetings: null == meetings ? _self.meetings : meetings // ignore: cast_nullable_to_non_nullable
as List<CrmMeetingItem>,calls: null == calls ? _self.calls : calls // ignore: cast_nullable_to_non_nullable
as List<CrmCallItem>,owners: null == owners ? _self.owners : owners // ignore: cast_nullable_to_non_nullable
as List<CrmLeadOwnerOption>,openDeals: null == openDeals ? _self.openDeals : openDeals // ignore: cast_nullable_to_non_nullable
as List<CrmDeal>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CrmActivitiesControllerState].
extension CrmActivitiesControllerStatePatterns on CrmActivitiesControllerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrmActivitiesControllerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrmActivitiesControllerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrmActivitiesControllerState value)  $default,){
final _that = this;
switch (_that) {
case _CrmActivitiesControllerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrmActivitiesControllerState value)?  $default,){
final _that = this;
switch (_that) {
case _CrmActivitiesControllerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tabIndex,  String taskView,  String? taskTypeFilter,  String? taskOwnerFilter,  String taskSearch,  bool upcomingMeetings,  String callKindFilter,  String? callDirectionFilter,  String callSearch,  List<CrmTaskItem> tasks,  CrmTasksSummary? tasksSummary,  List<CrmMeetingItem> meetings,  List<CrmCallItem> calls,  List<CrmLeadOwnerOption> owners,  List<CrmDeal> openDeals,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrmActivitiesControllerState() when $default != null:
return $default(_that.tabIndex,_that.taskView,_that.taskTypeFilter,_that.taskOwnerFilter,_that.taskSearch,_that.upcomingMeetings,_that.callKindFilter,_that.callDirectionFilter,_that.callSearch,_that.tasks,_that.tasksSummary,_that.meetings,_that.calls,_that.owners,_that.openDeals,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tabIndex,  String taskView,  String? taskTypeFilter,  String? taskOwnerFilter,  String taskSearch,  bool upcomingMeetings,  String callKindFilter,  String? callDirectionFilter,  String callSearch,  List<CrmTaskItem> tasks,  CrmTasksSummary? tasksSummary,  List<CrmMeetingItem> meetings,  List<CrmCallItem> calls,  List<CrmLeadOwnerOption> owners,  List<CrmDeal> openDeals,  bool isLoading,  bool isMutating,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CrmActivitiesControllerState():
return $default(_that.tabIndex,_that.taskView,_that.taskTypeFilter,_that.taskOwnerFilter,_that.taskSearch,_that.upcomingMeetings,_that.callKindFilter,_that.callDirectionFilter,_that.callSearch,_that.tasks,_that.tasksSummary,_that.meetings,_that.calls,_that.owners,_that.openDeals,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tabIndex,  String taskView,  String? taskTypeFilter,  String? taskOwnerFilter,  String taskSearch,  bool upcomingMeetings,  String callKindFilter,  String? callDirectionFilter,  String callSearch,  List<CrmTaskItem> tasks,  CrmTasksSummary? tasksSummary,  List<CrmMeetingItem> meetings,  List<CrmCallItem> calls,  List<CrmLeadOwnerOption> owners,  List<CrmDeal> openDeals,  bool isLoading,  bool isMutating,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CrmActivitiesControllerState() when $default != null:
return $default(_that.tabIndex,_that.taskView,_that.taskTypeFilter,_that.taskOwnerFilter,_that.taskSearch,_that.upcomingMeetings,_that.callKindFilter,_that.callDirectionFilter,_that.callSearch,_that.tasks,_that.tasksSummary,_that.meetings,_that.calls,_that.owners,_that.openDeals,_that.isLoading,_that.isMutating,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CrmActivitiesControllerState extends CrmActivitiesControllerState {
  const _CrmActivitiesControllerState({this.tabIndex = 0, this.taskView = 'all', this.taskTypeFilter, this.taskOwnerFilter, this.taskSearch = '', this.upcomingMeetings = true, this.callKindFilter = 'all', this.callDirectionFilter, this.callSearch = '',  List<CrmTaskItem> tasks = const [], this.tasksSummary,  List<CrmMeetingItem> meetings = const [],  List<CrmCallItem> calls = const [],  List<CrmLeadOwnerOption> owners = const [],  List<CrmDeal> openDeals = const [], this.isLoading = true, this.isMutating = false, this.errorMessage}): _tasks = tasks,_meetings = meetings,_calls = calls,_owners = owners,_openDeals = openDeals,super._();
  

@override@JsonKey() final  int tabIndex;
@override@JsonKey() final  String taskView;
@override final  String? taskTypeFilter;
@override final  String? taskOwnerFilter;
@override@JsonKey() final  String taskSearch;
@override@JsonKey() final  bool upcomingMeetings;
@override@JsonKey() final  String callKindFilter;
@override final  String? callDirectionFilter;
@override@JsonKey() final  String callSearch;
 final  List<CrmTaskItem> _tasks;
@override@JsonKey() List<CrmTaskItem> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

@override final  CrmTasksSummary? tasksSummary;
 final  List<CrmMeetingItem> _meetings;
@override@JsonKey() List<CrmMeetingItem> get meetings {
  if (_meetings is EqualUnmodifiableListView) return _meetings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meetings);
}

 final  List<CrmCallItem> _calls;
@override@JsonKey() List<CrmCallItem> get calls {
  if (_calls is EqualUnmodifiableListView) return _calls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_calls);
}

 final  List<CrmLeadOwnerOption> _owners;
@override@JsonKey() List<CrmLeadOwnerOption> get owners {
  if (_owners is EqualUnmodifiableListView) return _owners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_owners);
}

 final  List<CrmDeal> _openDeals;
@override@JsonKey() List<CrmDeal> get openDeals {
  if (_openDeals is EqualUnmodifiableListView) return _openDeals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_openDeals);
}

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isMutating;
@override final  String? errorMessage;

/// Create a copy of CrmActivitiesControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrmActivitiesControllerStateCopyWith<_CrmActivitiesControllerState> get copyWith => __$CrmActivitiesControllerStateCopyWithImpl<_CrmActivitiesControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrmActivitiesControllerState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.taskView, taskView) || other.taskView == taskView)&&(identical(other.taskTypeFilter, taskTypeFilter) || other.taskTypeFilter == taskTypeFilter)&&(identical(other.taskOwnerFilter, taskOwnerFilter) || other.taskOwnerFilter == taskOwnerFilter)&&(identical(other.taskSearch, taskSearch) || other.taskSearch == taskSearch)&&(identical(other.upcomingMeetings, upcomingMeetings) || other.upcomingMeetings == upcomingMeetings)&&(identical(other.callKindFilter, callKindFilter) || other.callKindFilter == callKindFilter)&&(identical(other.callDirectionFilter, callDirectionFilter) || other.callDirectionFilter == callDirectionFilter)&&(identical(other.callSearch, callSearch) || other.callSearch == callSearch)&&const DeepCollectionEquality().equals(other.tasks, _tasks)&&(identical(other.tasksSummary, tasksSummary) || other.tasksSummary == tasksSummary)&&const DeepCollectionEquality().equals(other.meetings, _meetings)&&const DeepCollectionEquality().equals(other.calls, _calls)&&const DeepCollectionEquality().equals(other.owners, _owners)&&const DeepCollectionEquality().equals(other.openDeals, _openDeals)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isMutating, isMutating) || other.isMutating == isMutating)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,tabIndex,taskView,taskTypeFilter,taskOwnerFilter,taskSearch,upcomingMeetings,callKindFilter,callDirectionFilter,callSearch,const DeepCollectionEquality().hash(_tasks),tasksSummary,const DeepCollectionEquality().hash(_meetings),const DeepCollectionEquality().hash(_calls),const DeepCollectionEquality().hash(_owners),const DeepCollectionEquality().hash(_openDeals),isLoading,isMutating,errorMessage);
}

@override
String toString() {
    return 'CrmActivitiesControllerState(tabIndex: $tabIndex, taskView: $taskView, taskTypeFilter: $taskTypeFilter, taskOwnerFilter: $taskOwnerFilter, taskSearch: $taskSearch, upcomingMeetings: $upcomingMeetings, callKindFilter: $callKindFilter, callDirectionFilter: $callDirectionFilter, callSearch: $callSearch, tasks: $tasks, tasksSummary: $tasksSummary, meetings: $meetings, calls: $calls, owners: $owners, openDeals: $openDeals, isLoading: $isLoading, isMutating: $isMutating, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CrmActivitiesControllerStateCopyWith<$Res> implements $CrmActivitiesControllerStateCopyWith<$Res> {
  factory _$CrmActivitiesControllerStateCopyWith(_CrmActivitiesControllerState value, $Res Function(_CrmActivitiesControllerState) _then) = __$CrmActivitiesControllerStateCopyWithImpl;
@override @useResult
$Res call({
 int tabIndex, String taskView, String? taskTypeFilter, String? taskOwnerFilter, String taskSearch, bool upcomingMeetings, String callKindFilter, String? callDirectionFilter, String callSearch, List<CrmTaskItem> tasks, CrmTasksSummary? tasksSummary, List<CrmMeetingItem> meetings, List<CrmCallItem> calls, List<CrmLeadOwnerOption> owners, List<CrmDeal> openDeals, bool isLoading, bool isMutating, String? errorMessage
});




}
/// @nodoc
class __$CrmActivitiesControllerStateCopyWithImpl<$Res>
    implements _$CrmActivitiesControllerStateCopyWith<$Res> {
  __$CrmActivitiesControllerStateCopyWithImpl(this._self, this._then);

  final _CrmActivitiesControllerState _self;
  final $Res Function(_CrmActivitiesControllerState) _then;

/// Create a copy of CrmActivitiesControllerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tabIndex = null,Object? taskView = null,Object? taskTypeFilter = freezed,Object? taskOwnerFilter = freezed,Object? taskSearch = null,Object? upcomingMeetings = null,Object? callKindFilter = null,Object? callDirectionFilter = freezed,Object? callSearch = null,Object? tasks = null,Object? tasksSummary = freezed,Object? meetings = null,Object? calls = null,Object? owners = null,Object? openDeals = null,Object? isLoading = null,Object? isMutating = null,Object? errorMessage = freezed,}) {
  return _then(_CrmActivitiesControllerState(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,taskView: null == taskView ? _self.taskView : taskView // ignore: cast_nullable_to_non_nullable
as String,taskTypeFilter: freezed == taskTypeFilter ? _self.taskTypeFilter : taskTypeFilter // ignore: cast_nullable_to_non_nullable
as String?,taskOwnerFilter: freezed == taskOwnerFilter ? _self.taskOwnerFilter : taskOwnerFilter // ignore: cast_nullable_to_non_nullable
as String?,taskSearch: null == taskSearch ? _self.taskSearch : taskSearch // ignore: cast_nullable_to_non_nullable
as String,upcomingMeetings: null == upcomingMeetings ? _self.upcomingMeetings : upcomingMeetings // ignore: cast_nullable_to_non_nullable
as bool,callKindFilter: null == callKindFilter ? _self.callKindFilter : callKindFilter // ignore: cast_nullable_to_non_nullable
as String,callDirectionFilter: freezed == callDirectionFilter ? _self.callDirectionFilter : callDirectionFilter // ignore: cast_nullable_to_non_nullable
as String?,callSearch: null == callSearch ? _self.callSearch : callSearch // ignore: cast_nullable_to_non_nullable
as String,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<CrmTaskItem>,tasksSummary: freezed == tasksSummary ? _self.tasksSummary : tasksSummary // ignore: cast_nullable_to_non_nullable
as CrmTasksSummary?,meetings: null == meetings ? _self._meetings : meetings // ignore: cast_nullable_to_non_nullable
as List<CrmMeetingItem>,calls: null == calls ? _self._calls : calls // ignore: cast_nullable_to_non_nullable
as List<CrmCallItem>,owners: null == owners ? _self._owners : owners // ignore: cast_nullable_to_non_nullable
as List<CrmLeadOwnerOption>,openDeals: null == openDeals ? _self._openDeals : openDeals // ignore: cast_nullable_to_non_nullable
as List<CrmDeal>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isMutating: null == isMutating ? _self.isMutating : isMutating // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
