// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'templates_controller_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TemplatesControllerState {

 List<MessageTemplate> get templates; bool get isLoading; bool get isSyncing; String get selectedChannel; String get selectedCategory; String get selectedStatus; String get searchQuery; String? get syncBanner; String? get errorMessage;
/// Create a copy of TemplatesControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplatesControllerStateCopyWith<TemplatesControllerState> get copyWith => _$TemplatesControllerStateCopyWithImpl<TemplatesControllerState>(this as TemplatesControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TemplatesControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplatesControllerState&&const DeepCollectionEquality().equals(other.templates, _this.templates)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isSyncing, _this.isSyncing) || other.isSyncing == _this.isSyncing)&&(identical(other.selectedChannel, _this.selectedChannel) || other.selectedChannel == _this.selectedChannel)&&(identical(other.selectedCategory, _this.selectedCategory) || other.selectedCategory == _this.selectedCategory)&&(identical(other.selectedStatus, _this.selectedStatus) || other.selectedStatus == _this.selectedStatus)&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery)&&(identical(other.syncBanner, _this.syncBanner) || other.syncBanner == _this.syncBanner)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as TemplatesControllerState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.templates),_this.isLoading,_this.isSyncing,_this.selectedChannel,_this.selectedCategory,_this.selectedStatus,_this.searchQuery,_this.syncBanner,_this.errorMessage);
}

@override
String toString() {
  final _this = this as TemplatesControllerState;
  return 'TemplatesControllerState(templates: ${_this.templates}, isLoading: ${_this.isLoading}, isSyncing: ${_this.isSyncing}, selectedChannel: ${_this.selectedChannel}, selectedCategory: ${_this.selectedCategory}, selectedStatus: ${_this.selectedStatus}, searchQuery: ${_this.searchQuery}, syncBanner: ${_this.syncBanner}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $TemplatesControllerStateCopyWith<$Res>  {
  factory $TemplatesControllerStateCopyWith(TemplatesControllerState value, $Res Function(TemplatesControllerState) _then) = _$TemplatesControllerStateCopyWithImpl;
@useResult
$Res call({
 List<MessageTemplate> templates, bool isLoading, bool isSyncing, String selectedChannel, String selectedCategory, String selectedStatus, String searchQuery, String? syncBanner, String? errorMessage
});




}
/// @nodoc
class _$TemplatesControllerStateCopyWithImpl<$Res>
    implements $TemplatesControllerStateCopyWith<$Res> {
  _$TemplatesControllerStateCopyWithImpl(this._self, this._then);

  final TemplatesControllerState _self;
  final $Res Function(TemplatesControllerState) _then;

/// Create a copy of TemplatesControllerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? templates = null,Object? isLoading = null,Object? isSyncing = null,Object? selectedChannel = null,Object? selectedCategory = null,Object? selectedStatus = null,Object? searchQuery = null,Object? syncBanner = freezed,Object? errorMessage = freezed,}) {
  return _then(TemplatesControllerState(
templates: null == templates ? _self.templates : templates // ignore: cast_nullable_to_non_nullable
as List<MessageTemplate>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSyncing: null == isSyncing ? _self.isSyncing : isSyncing // ignore: cast_nullable_to_non_nullable
as bool,selectedChannel: null == selectedChannel ? _self.selectedChannel : selectedChannel // ignore: cast_nullable_to_non_nullable
as String,selectedCategory: null == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as String,selectedStatus: null == selectedStatus ? _self.selectedStatus : selectedStatus // ignore: cast_nullable_to_non_nullable
as String,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,syncBanner: freezed == syncBanner ? _self.syncBanner : syncBanner // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TemplatesControllerState].
extension TemplatesControllerStatePatterns on TemplatesControllerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplatesControllerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplatesControllerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplatesControllerState value)  $default,){
final _that = this;
switch (_that) {
case _TemplatesControllerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplatesControllerState value)?  $default,){
final _that = this;
switch (_that) {
case _TemplatesControllerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MessageTemplate> templates,  bool isLoading,  bool isSyncing,  String selectedChannel,  String selectedCategory,  String selectedStatus,  String searchQuery,  String? syncBanner,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplatesControllerState() when $default != null:
return $default(_that.templates,_that.isLoading,_that.isSyncing,_that.selectedChannel,_that.selectedCategory,_that.selectedStatus,_that.searchQuery,_that.syncBanner,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MessageTemplate> templates,  bool isLoading,  bool isSyncing,  String selectedChannel,  String selectedCategory,  String selectedStatus,  String searchQuery,  String? syncBanner,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _TemplatesControllerState():
return $default(_that.templates,_that.isLoading,_that.isSyncing,_that.selectedChannel,_that.selectedCategory,_that.selectedStatus,_that.searchQuery,_that.syncBanner,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MessageTemplate> templates,  bool isLoading,  bool isSyncing,  String selectedChannel,  String selectedCategory,  String selectedStatus,  String searchQuery,  String? syncBanner,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _TemplatesControllerState() when $default != null:
return $default(_that.templates,_that.isLoading,_that.isSyncing,_that.selectedChannel,_that.selectedCategory,_that.selectedStatus,_that.searchQuery,_that.syncBanner,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _TemplatesControllerState extends TemplatesControllerState {
  const _TemplatesControllerState({ List<MessageTemplate> templates = const [], this.isLoading = false, this.isSyncing = false, this.selectedChannel = 'whatsapp', this.selectedCategory = 'all', this.selectedStatus = 'all', this.searchQuery = '', this.syncBanner, this.errorMessage}): _templates = templates,super._();
  

 final  List<MessageTemplate> _templates;
@override@JsonKey() List<MessageTemplate> get templates {
  if (_templates is EqualUnmodifiableListView) return _templates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_templates);
}

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isSyncing;
@override@JsonKey() final  String selectedChannel;
@override@JsonKey() final  String selectedCategory;
@override@JsonKey() final  String selectedStatus;
@override@JsonKey() final  String searchQuery;
@override final  String? syncBanner;
@override final  String? errorMessage;

/// Create a copy of TemplatesControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplatesControllerStateCopyWith<_TemplatesControllerState> get copyWith => __$TemplatesControllerStateCopyWithImpl<_TemplatesControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplatesControllerState&&const DeepCollectionEquality().equals(other.templates, _templates)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSyncing, isSyncing) || other.isSyncing == isSyncing)&&(identical(other.selectedChannel, selectedChannel) || other.selectedChannel == selectedChannel)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.selectedStatus, selectedStatus) || other.selectedStatus == selectedStatus)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.syncBanner, syncBanner) || other.syncBanner == syncBanner)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_templates),isLoading,isSyncing,selectedChannel,selectedCategory,selectedStatus,searchQuery,syncBanner,errorMessage);
}

@override
String toString() {
    return 'TemplatesControllerState(templates: $templates, isLoading: $isLoading, isSyncing: $isSyncing, selectedChannel: $selectedChannel, selectedCategory: $selectedCategory, selectedStatus: $selectedStatus, searchQuery: $searchQuery, syncBanner: $syncBanner, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$TemplatesControllerStateCopyWith<$Res> implements $TemplatesControllerStateCopyWith<$Res> {
  factory _$TemplatesControllerStateCopyWith(_TemplatesControllerState value, $Res Function(_TemplatesControllerState) _then) = __$TemplatesControllerStateCopyWithImpl;
@override @useResult
$Res call({
 List<MessageTemplate> templates, bool isLoading, bool isSyncing, String selectedChannel, String selectedCategory, String selectedStatus, String searchQuery, String? syncBanner, String? errorMessage
});




}
/// @nodoc
class __$TemplatesControllerStateCopyWithImpl<$Res>
    implements _$TemplatesControllerStateCopyWith<$Res> {
  __$TemplatesControllerStateCopyWithImpl(this._self, this._then);

  final _TemplatesControllerState _self;
  final $Res Function(_TemplatesControllerState) _then;

/// Create a copy of TemplatesControllerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? templates = null,Object? isLoading = null,Object? isSyncing = null,Object? selectedChannel = null,Object? selectedCategory = null,Object? selectedStatus = null,Object? searchQuery = null,Object? syncBanner = freezed,Object? errorMessage = freezed,}) {
  return _then(_TemplatesControllerState(
templates: null == templates ? _self._templates : templates // ignore: cast_nullable_to_non_nullable
as List<MessageTemplate>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSyncing: null == isSyncing ? _self.isSyncing : isSyncing // ignore: cast_nullable_to_non_nullable
as bool,selectedChannel: null == selectedChannel ? _self.selectedChannel : selectedChannel // ignore: cast_nullable_to_non_nullable
as String,selectedCategory: null == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as String,selectedStatus: null == selectedStatus ? _self.selectedStatus : selectedStatus // ignore: cast_nullable_to_non_nullable
as String,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,syncBanner: freezed == syncBanner ? _self.syncBanner : syncBanner // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
