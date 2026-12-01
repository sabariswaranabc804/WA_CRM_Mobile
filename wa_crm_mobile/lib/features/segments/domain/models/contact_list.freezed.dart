// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FilterCondition {

 String get field; String get operator; dynamic get value;
/// Create a copy of FilterCondition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterConditionCopyWith<FilterCondition> get copyWith => _$FilterConditionCopyWithImpl<FilterCondition>(this as FilterCondition, _$identity);

  /// Serializes this FilterCondition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FilterCondition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterCondition&&(identical(other.field, _this.field) || other.field == _this.field)&&(identical(other.operator, _this.operator) || other.operator == _this.operator)&&const DeepCollectionEquality().equals(other.value, _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FilterCondition;
  return Object.hash(runtimeType,_this.field,_this.operator,const DeepCollectionEquality().hash(_this.value));
}

@override
String toString() {
  final _this = this as FilterCondition;
  return 'FilterCondition(field: ${_this.field}, operator: ${_this.operator}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $FilterConditionCopyWith<$Res>  {
  factory $FilterConditionCopyWith(FilterCondition value, $Res Function(FilterCondition) _then) = _$FilterConditionCopyWithImpl;
@useResult
$Res call({
 String field, String operator, dynamic value
});




}
/// @nodoc
class _$FilterConditionCopyWithImpl<$Res>
    implements $FilterConditionCopyWith<$Res> {
  _$FilterConditionCopyWithImpl(this._self, this._then);

  final FilterCondition _self;
  final $Res Function(FilterCondition) _then;

/// Create a copy of FilterCondition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? field = null,Object? operator = null,Object? value = freezed,}) {
  return _then(FilterCondition(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String,operator: null == operator ? _self.operator : operator // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [FilterCondition].
extension FilterConditionPatterns on FilterCondition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FilterCondition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FilterCondition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FilterCondition value)  $default,){
final _that = this;
switch (_that) {
case _FilterCondition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FilterCondition value)?  $default,){
final _that = this;
switch (_that) {
case _FilterCondition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String field,  String operator,  dynamic value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FilterCondition() when $default != null:
return $default(_that.field,_that.operator,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String field,  String operator,  dynamic value)  $default,) {final _that = this;
switch (_that) {
case _FilterCondition():
return $default(_that.field,_that.operator,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String field,  String operator,  dynamic value)?  $default,) {final _that = this;
switch (_that) {
case _FilterCondition() when $default != null:
return $default(_that.field,_that.operator,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FilterCondition implements FilterCondition {
  const _FilterCondition({required this.field, required this.operator, required this.value});
  factory _FilterCondition.fromJson(Map<String, dynamic> json) => _$FilterConditionFromJson(json);

@override final  String field;
@override final  String operator;
@override final  dynamic value;

/// Create a copy of FilterCondition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilterConditionCopyWith<_FilterCondition> get copyWith => __$FilterConditionCopyWithImpl<_FilterCondition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FilterConditionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilterCondition&&(identical(other.field, field) || other.field == field)&&(identical(other.operator, operator) || other.operator == operator)&&const DeepCollectionEquality().equals(other.value, value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,field,operator,const DeepCollectionEquality().hash(value));
}

@override
String toString() {
    return 'FilterCondition(field: $field, operator: $operator, value: $value)';
}


}

/// @nodoc
abstract mixin class _$FilterConditionCopyWith<$Res> implements $FilterConditionCopyWith<$Res> {
  factory _$FilterConditionCopyWith(_FilterCondition value, $Res Function(_FilterCondition) _then) = __$FilterConditionCopyWithImpl;
@override @useResult
$Res call({
 String field, String operator, dynamic value
});




}
/// @nodoc
class __$FilterConditionCopyWithImpl<$Res>
    implements _$FilterConditionCopyWith<$Res> {
  __$FilterConditionCopyWithImpl(this._self, this._then);

  final _FilterCondition _self;
  final $Res Function(_FilterCondition) _then;

/// Create a copy of FilterCondition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? field = null,Object? operator = null,Object? value = freezed,}) {
  return _then(_FilterCondition(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String,operator: null == operator ? _self.operator : operator // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}


/// @nodoc
mixin _$FilterRules {

 String get operator; List<FilterCondition> get conditions;
/// Create a copy of FilterRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterRulesCopyWith<FilterRules> get copyWith => _$FilterRulesCopyWithImpl<FilterRules>(this as FilterRules, _$identity);

  /// Serializes this FilterRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FilterRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterRules&&(identical(other.operator, _this.operator) || other.operator == _this.operator)&&const DeepCollectionEquality().equals(other.conditions, _this.conditions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FilterRules;
  return Object.hash(runtimeType,_this.operator,const DeepCollectionEquality().hash(_this.conditions));
}

@override
String toString() {
  final _this = this as FilterRules;
  return 'FilterRules(operator: ${_this.operator}, conditions: ${_this.conditions})';
}


}

/// @nodoc
abstract mixin class $FilterRulesCopyWith<$Res>  {
  factory $FilterRulesCopyWith(FilterRules value, $Res Function(FilterRules) _then) = _$FilterRulesCopyWithImpl;
@useResult
$Res call({
 String operator, List<FilterCondition> conditions
});




}
/// @nodoc
class _$FilterRulesCopyWithImpl<$Res>
    implements $FilterRulesCopyWith<$Res> {
  _$FilterRulesCopyWithImpl(this._self, this._then);

  final FilterRules _self;
  final $Res Function(FilterRules) _then;

/// Create a copy of FilterRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operator = null,Object? conditions = null,}) {
  return _then(FilterRules(
operator: null == operator ? _self.operator : operator // ignore: cast_nullable_to_non_nullable
as String,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as List<FilterCondition>,
  ));
}

}


/// Adds pattern-matching-related methods to [FilterRules].
extension FilterRulesPatterns on FilterRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FilterRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FilterRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FilterRules value)  $default,){
final _that = this;
switch (_that) {
case _FilterRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FilterRules value)?  $default,){
final _that = this;
switch (_that) {
case _FilterRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String operator,  List<FilterCondition> conditions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FilterRules() when $default != null:
return $default(_that.operator,_that.conditions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String operator,  List<FilterCondition> conditions)  $default,) {final _that = this;
switch (_that) {
case _FilterRules():
return $default(_that.operator,_that.conditions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String operator,  List<FilterCondition> conditions)?  $default,) {final _that = this;
switch (_that) {
case _FilterRules() when $default != null:
return $default(_that.operator,_that.conditions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FilterRules implements FilterRules {
  const _FilterRules({this.operator = 'AND',  List<FilterCondition> conditions = const []}): _conditions = conditions;
  factory _FilterRules.fromJson(Map<String, dynamic> json) => _$FilterRulesFromJson(json);

@override@JsonKey() final  String operator;
 final  List<FilterCondition> _conditions;
@override@JsonKey() List<FilterCondition> get conditions {
  if (_conditions is EqualUnmodifiableListView) return _conditions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conditions);
}


/// Create a copy of FilterRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilterRulesCopyWith<_FilterRules> get copyWith => __$FilterRulesCopyWithImpl<_FilterRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FilterRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilterRules&&(identical(other.operator, operator) || other.operator == operator)&&const DeepCollectionEquality().equals(other.conditions, _conditions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,operator,const DeepCollectionEquality().hash(_conditions));
}

@override
String toString() {
    return 'FilterRules(operator: $operator, conditions: $conditions)';
}


}

/// @nodoc
abstract mixin class _$FilterRulesCopyWith<$Res> implements $FilterRulesCopyWith<$Res> {
  factory _$FilterRulesCopyWith(_FilterRules value, $Res Function(_FilterRules) _then) = __$FilterRulesCopyWithImpl;
@override @useResult
$Res call({
 String operator, List<FilterCondition> conditions
});




}
/// @nodoc
class __$FilterRulesCopyWithImpl<$Res>
    implements _$FilterRulesCopyWith<$Res> {
  __$FilterRulesCopyWithImpl(this._self, this._then);

  final _FilterRules _self;
  final $Res Function(_FilterRules) _then;

/// Create a copy of FilterRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operator = null,Object? conditions = null,}) {
  return _then(_FilterRules(
operator: null == operator ? _self.operator : operator // ignore: cast_nullable_to_non_nullable
as String,conditions: null == conditions ? _self._conditions : conditions // ignore: cast_nullable_to_non_nullable
as List<FilterCondition>,
  ));
}


}


/// @nodoc
mixin _$ContactList {

@JsonKey(fromJson: asInt) int get id; String get name; String get type; String? get description;@JsonKey(name: 'member_count', fromJson: asInt) int get memberCount;@JsonKey(name: 'recipient_count', fromJson: asInt) int get legacyRecipientCount;@JsonKey(name: 'filter_rules') FilterRules? get filterRules;@JsonKey(name: 'created_at') String? get createdAt;
/// Create a copy of ContactList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactListCopyWith<ContactList> get copyWith => _$ContactListCopyWithImpl<ContactList>(this as ContactList, _$identity);

  /// Serializes this ContactList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ContactList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactList&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.memberCount, _this.memberCount) || other.memberCount == _this.memberCount)&&(identical(other.legacyRecipientCount, _this.legacyRecipientCount) || other.legacyRecipientCount == _this.legacyRecipientCount)&&(identical(other.filterRules, _this.filterRules) || other.filterRules == _this.filterRules)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContactList;
  return Object.hash(runtimeType,_this.id,_this.name,_this.type,_this.description,_this.memberCount,_this.legacyRecipientCount,_this.filterRules,_this.createdAt);
}

@override
String toString() {
  final _this = this as ContactList;
  return 'ContactList(id: ${_this.id}, name: ${_this.name}, type: ${_this.type}, description: ${_this.description}, memberCount: ${_this.memberCount}, legacyRecipientCount: ${_this.legacyRecipientCount}, filterRules: ${_this.filterRules}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $ContactListCopyWith<$Res>  {
  factory $ContactListCopyWith(ContactList value, $Res Function(ContactList) _then) = _$ContactListCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: asInt) int id, String name, String type, String? description,@JsonKey(name: 'member_count', fromJson: asInt) int memberCount,@JsonKey(name: 'recipient_count', fromJson: asInt) int legacyRecipientCount,@JsonKey(name: 'filter_rules') FilterRules? filterRules,@JsonKey(name: 'created_at') String? createdAt
});


$FilterRulesCopyWith<$Res>? get filterRules;

}
/// @nodoc
class _$ContactListCopyWithImpl<$Res>
    implements $ContactListCopyWith<$Res> {
  _$ContactListCopyWithImpl(this._self, this._then);

  final ContactList _self;
  final $Res Function(ContactList) _then;

/// Create a copy of ContactList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? description = freezed,Object? memberCount = null,Object? legacyRecipientCount = null,Object? filterRules = freezed,Object? createdAt = freezed,}) {
  return _then(ContactList(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,legacyRecipientCount: null == legacyRecipientCount ? _self.legacyRecipientCount : legacyRecipientCount // ignore: cast_nullable_to_non_nullable
as int,filterRules: freezed == filterRules ? _self.filterRules : filterRules // ignore: cast_nullable_to_non_nullable
as FilterRules?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ContactList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FilterRulesCopyWith<$Res>? get filterRules {
    if (_self.filterRules == null) {
    return null;
  }

  return $FilterRulesCopyWith<$Res>(_self.filterRules!, (value) {
    return _then(_self.copyWith(filterRules: value));
  });
}
}


/// Adds pattern-matching-related methods to [ContactList].
extension ContactListPatterns on ContactList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactList value)  $default,){
final _that = this;
switch (_that) {
case _ContactList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactList value)?  $default,){
final _that = this;
switch (_that) {
case _ContactList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id,  String name,  String type,  String? description, @JsonKey(name: 'member_count', fromJson: asInt)  int memberCount, @JsonKey(name: 'recipient_count', fromJson: asInt)  int legacyRecipientCount, @JsonKey(name: 'filter_rules')  FilterRules? filterRules, @JsonKey(name: 'created_at')  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactList() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.description,_that.memberCount,_that.legacyRecipientCount,_that.filterRules,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: asInt)  int id,  String name,  String type,  String? description, @JsonKey(name: 'member_count', fromJson: asInt)  int memberCount, @JsonKey(name: 'recipient_count', fromJson: asInt)  int legacyRecipientCount, @JsonKey(name: 'filter_rules')  FilterRules? filterRules, @JsonKey(name: 'created_at')  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _ContactList():
return $default(_that.id,_that.name,_that.type,_that.description,_that.memberCount,_that.legacyRecipientCount,_that.filterRules,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: asInt)  int id,  String name,  String type,  String? description, @JsonKey(name: 'member_count', fromJson: asInt)  int memberCount, @JsonKey(name: 'recipient_count', fromJson: asInt)  int legacyRecipientCount, @JsonKey(name: 'filter_rules')  FilterRules? filterRules, @JsonKey(name: 'created_at')  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ContactList() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.description,_that.memberCount,_that.legacyRecipientCount,_that.filterRules,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContactList extends ContactList {
  const _ContactList({@JsonKey(fromJson: asInt) required this.id, required this.name, this.type = 'static', this.description, @JsonKey(name: 'member_count', fromJson: asInt) this.memberCount = 0, @JsonKey(name: 'recipient_count', fromJson: asInt) this.legacyRecipientCount = 0, @JsonKey(name: 'filter_rules') this.filterRules, @JsonKey(name: 'created_at') this.createdAt}): super._();
  factory _ContactList.fromJson(Map<String, dynamic> json) => _$ContactListFromJson(json);

@override@JsonKey(fromJson: asInt) final  int id;
@override final  String name;
@override@JsonKey() final  String type;
@override final  String? description;
@override@JsonKey(name: 'member_count', fromJson: asInt) final  int memberCount;
@override@JsonKey(name: 'recipient_count', fromJson: asInt) final  int legacyRecipientCount;
@override@JsonKey(name: 'filter_rules') final  FilterRules? filterRules;
@override@JsonKey(name: 'created_at') final  String? createdAt;

/// Create a copy of ContactList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactListCopyWith<_ContactList> get copyWith => __$ContactListCopyWithImpl<_ContactList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactList&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount)&&(identical(other.legacyRecipientCount, legacyRecipientCount) || other.legacyRecipientCount == legacyRecipientCount)&&(identical(other.filterRules, filterRules) || other.filterRules == filterRules)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,type,description,memberCount,legacyRecipientCount,filterRules,createdAt);
}

@override
String toString() {
    return 'ContactList(id: $id, name: $name, type: $type, description: $description, memberCount: $memberCount, legacyRecipientCount: $legacyRecipientCount, filterRules: $filterRules, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ContactListCopyWith<$Res> implements $ContactListCopyWith<$Res> {
  factory _$ContactListCopyWith(_ContactList value, $Res Function(_ContactList) _then) = __$ContactListCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: asInt) int id, String name, String type, String? description,@JsonKey(name: 'member_count', fromJson: asInt) int memberCount,@JsonKey(name: 'recipient_count', fromJson: asInt) int legacyRecipientCount,@JsonKey(name: 'filter_rules') FilterRules? filterRules,@JsonKey(name: 'created_at') String? createdAt
});


@override $FilterRulesCopyWith<$Res>? get filterRules;

}
/// @nodoc
class __$ContactListCopyWithImpl<$Res>
    implements _$ContactListCopyWith<$Res> {
  __$ContactListCopyWithImpl(this._self, this._then);

  final _ContactList _self;
  final $Res Function(_ContactList) _then;

/// Create a copy of ContactList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? description = freezed,Object? memberCount = null,Object? legacyRecipientCount = null,Object? filterRules = freezed,Object? createdAt = freezed,}) {
  return _then(_ContactList(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,legacyRecipientCount: null == legacyRecipientCount ? _self.legacyRecipientCount : legacyRecipientCount // ignore: cast_nullable_to_non_nullable
as int,filterRules: freezed == filterRules ? _self.filterRules : filterRules // ignore: cast_nullable_to_non_nullable
as FilterRules?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ContactList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FilterRulesCopyWith<$Res>? get filterRules {
    if (_self.filterRules == null) {
    return null;
  }

  return $FilterRulesCopyWith<$Res>(_self.filterRules!, (value) {
    return _then(_self.copyWith(filterRules: value));
  });
}
}


/// @nodoc
mixin _$SegmentPreview {

@JsonKey(name: 'totalMatched', fromJson: asInt) int get totalMatched;@JsonKey(name: 'count', fromJson: asInt) int get legacyCount; List<Map<String, dynamic>> get contacts;@JsonKey(name: 'recipients') List<Map<String, dynamic>> get legacyRecipients;
/// Create a copy of SegmentPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SegmentPreviewCopyWith<SegmentPreview> get copyWith => _$SegmentPreviewCopyWithImpl<SegmentPreview>(this as SegmentPreview, _$identity);

  /// Serializes this SegmentPreview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SegmentPreview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SegmentPreview&&(identical(other.totalMatched, _this.totalMatched) || other.totalMatched == _this.totalMatched)&&(identical(other.legacyCount, _this.legacyCount) || other.legacyCount == _this.legacyCount)&&const DeepCollectionEquality().equals(other.contacts, _this.contacts)&&const DeepCollectionEquality().equals(other.legacyRecipients, _this.legacyRecipients));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SegmentPreview;
  return Object.hash(runtimeType,_this.totalMatched,_this.legacyCount,const DeepCollectionEquality().hash(_this.contacts),const DeepCollectionEquality().hash(_this.legacyRecipients));
}

@override
String toString() {
  final _this = this as SegmentPreview;
  return 'SegmentPreview(totalMatched: ${_this.totalMatched}, legacyCount: ${_this.legacyCount}, contacts: ${_this.contacts}, legacyRecipients: ${_this.legacyRecipients})';
}


}

/// @nodoc
abstract mixin class $SegmentPreviewCopyWith<$Res>  {
  factory $SegmentPreviewCopyWith(SegmentPreview value, $Res Function(SegmentPreview) _then) = _$SegmentPreviewCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'totalMatched', fromJson: asInt) int totalMatched,@JsonKey(name: 'count', fromJson: asInt) int legacyCount, List<Map<String, dynamic>> contacts,@JsonKey(name: 'recipients') List<Map<String, dynamic>> legacyRecipients
});




}
/// @nodoc
class _$SegmentPreviewCopyWithImpl<$Res>
    implements $SegmentPreviewCopyWith<$Res> {
  _$SegmentPreviewCopyWithImpl(this._self, this._then);

  final SegmentPreview _self;
  final $Res Function(SegmentPreview) _then;

/// Create a copy of SegmentPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalMatched = null,Object? legacyCount = null,Object? contacts = null,Object? legacyRecipients = null,}) {
  return _then(SegmentPreview(
totalMatched: null == totalMatched ? _self.totalMatched : totalMatched // ignore: cast_nullable_to_non_nullable
as int,legacyCount: null == legacyCount ? _self.legacyCount : legacyCount // ignore: cast_nullable_to_non_nullable
as int,contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,legacyRecipients: null == legacyRecipients ? _self.legacyRecipients : legacyRecipients // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,
  ));
}

}


/// Adds pattern-matching-related methods to [SegmentPreview].
extension SegmentPreviewPatterns on SegmentPreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SegmentPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SegmentPreview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SegmentPreview value)  $default,){
final _that = this;
switch (_that) {
case _SegmentPreview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SegmentPreview value)?  $default,){
final _that = this;
switch (_that) {
case _SegmentPreview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'totalMatched', fromJson: asInt)  int totalMatched, @JsonKey(name: 'count', fromJson: asInt)  int legacyCount,  List<Map<String, dynamic>> contacts, @JsonKey(name: 'recipients')  List<Map<String, dynamic>> legacyRecipients)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SegmentPreview() when $default != null:
return $default(_that.totalMatched,_that.legacyCount,_that.contacts,_that.legacyRecipients);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'totalMatched', fromJson: asInt)  int totalMatched, @JsonKey(name: 'count', fromJson: asInt)  int legacyCount,  List<Map<String, dynamic>> contacts, @JsonKey(name: 'recipients')  List<Map<String, dynamic>> legacyRecipients)  $default,) {final _that = this;
switch (_that) {
case _SegmentPreview():
return $default(_that.totalMatched,_that.legacyCount,_that.contacts,_that.legacyRecipients);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'totalMatched', fromJson: asInt)  int totalMatched, @JsonKey(name: 'count', fromJson: asInt)  int legacyCount,  List<Map<String, dynamic>> contacts, @JsonKey(name: 'recipients')  List<Map<String, dynamic>> legacyRecipients)?  $default,) {final _that = this;
switch (_that) {
case _SegmentPreview() when $default != null:
return $default(_that.totalMatched,_that.legacyCount,_that.contacts,_that.legacyRecipients);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SegmentPreview extends SegmentPreview {
  const _SegmentPreview({@JsonKey(name: 'totalMatched', fromJson: asInt) this.totalMatched = 0, @JsonKey(name: 'count', fromJson: asInt) this.legacyCount = 0,  List<Map<String, dynamic>> contacts = const [], @JsonKey(name: 'recipients')  List<Map<String, dynamic>> legacyRecipients = const []}): _contacts = contacts,_legacyRecipients = legacyRecipients,super._();
  factory _SegmentPreview.fromJson(Map<String, dynamic> json) => _$SegmentPreviewFromJson(json);

@override@JsonKey(name: 'totalMatched', fromJson: asInt) final  int totalMatched;
@override@JsonKey(name: 'count', fromJson: asInt) final  int legacyCount;
 final  List<Map<String, dynamic>> _contacts;
@override@JsonKey() List<Map<String, dynamic>> get contacts {
  if (_contacts is EqualUnmodifiableListView) return _contacts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contacts);
}

 final  List<Map<String, dynamic>> _legacyRecipients;
@override@JsonKey(name: 'recipients') List<Map<String, dynamic>> get legacyRecipients {
  if (_legacyRecipients is EqualUnmodifiableListView) return _legacyRecipients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_legacyRecipients);
}


/// Create a copy of SegmentPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SegmentPreviewCopyWith<_SegmentPreview> get copyWith => __$SegmentPreviewCopyWithImpl<_SegmentPreview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SegmentPreviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SegmentPreview&&(identical(other.totalMatched, totalMatched) || other.totalMatched == totalMatched)&&(identical(other.legacyCount, legacyCount) || other.legacyCount == legacyCount)&&const DeepCollectionEquality().equals(other.contacts, _contacts)&&const DeepCollectionEquality().equals(other.legacyRecipients, _legacyRecipients));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalMatched,legacyCount,const DeepCollectionEquality().hash(_contacts),const DeepCollectionEquality().hash(_legacyRecipients));
}

@override
String toString() {
    return 'SegmentPreview(totalMatched: $totalMatched, legacyCount: $legacyCount, contacts: $contacts, legacyRecipients: $legacyRecipients)';
}


}

/// @nodoc
abstract mixin class _$SegmentPreviewCopyWith<$Res> implements $SegmentPreviewCopyWith<$Res> {
  factory _$SegmentPreviewCopyWith(_SegmentPreview value, $Res Function(_SegmentPreview) _then) = __$SegmentPreviewCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'totalMatched', fromJson: asInt) int totalMatched,@JsonKey(name: 'count', fromJson: asInt) int legacyCount, List<Map<String, dynamic>> contacts,@JsonKey(name: 'recipients') List<Map<String, dynamic>> legacyRecipients
});




}
/// @nodoc
class __$SegmentPreviewCopyWithImpl<$Res>
    implements _$SegmentPreviewCopyWith<$Res> {
  __$SegmentPreviewCopyWithImpl(this._self, this._then);

  final _SegmentPreview _self;
  final $Res Function(_SegmentPreview) _then;

/// Create a copy of SegmentPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalMatched = null,Object? legacyCount = null,Object? contacts = null,Object? legacyRecipients = null,}) {
  return _then(_SegmentPreview(
totalMatched: null == totalMatched ? _self.totalMatched : totalMatched // ignore: cast_nullable_to_non_nullable
as int,legacyCount: null == legacyCount ? _self.legacyCount : legacyCount // ignore: cast_nullable_to_non_nullable
as int,contacts: null == contacts ? _self._contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,legacyRecipients: null == legacyRecipients ? _self._legacyRecipients : legacyRecipients // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,
  ));
}


}

// dart format on
