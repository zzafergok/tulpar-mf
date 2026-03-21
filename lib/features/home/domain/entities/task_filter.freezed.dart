// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskFilterState {

 TaskQuickFilter get quickFilter; TaskPriority get priority; TaskStatusFilter get status; TaskTimeOfDayFilter get timeOfDay;
/// Create a copy of TaskFilterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskFilterStateCopyWith<TaskFilterState> get copyWith => _$TaskFilterStateCopyWithImpl<TaskFilterState>(this as TaskFilterState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskFilterState&&(identical(other.quickFilter, quickFilter) || other.quickFilter == quickFilter)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.status, status) || other.status == status)&&(identical(other.timeOfDay, timeOfDay) || other.timeOfDay == timeOfDay));
}


@override
int get hashCode => Object.hash(runtimeType,quickFilter,priority,status,timeOfDay);

@override
String toString() {
  return 'TaskFilterState(quickFilter: $quickFilter, priority: $priority, status: $status, timeOfDay: $timeOfDay)';
}


}

/// @nodoc
abstract mixin class $TaskFilterStateCopyWith<$Res>  {
  factory $TaskFilterStateCopyWith(TaskFilterState value, $Res Function(TaskFilterState) _then) = _$TaskFilterStateCopyWithImpl;
@useResult
$Res call({
 TaskQuickFilter quickFilter, TaskPriority priority, TaskStatusFilter status, TaskTimeOfDayFilter timeOfDay
});




}
/// @nodoc
class _$TaskFilterStateCopyWithImpl<$Res>
    implements $TaskFilterStateCopyWith<$Res> {
  _$TaskFilterStateCopyWithImpl(this._self, this._then);

  final TaskFilterState _self;
  final $Res Function(TaskFilterState) _then;

/// Create a copy of TaskFilterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quickFilter = null,Object? priority = null,Object? status = null,Object? timeOfDay = null,}) {
  return _then(_self.copyWith(
quickFilter: null == quickFilter ? _self.quickFilter : quickFilter // ignore: cast_nullable_to_non_nullable
as TaskQuickFilter,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskStatusFilter,timeOfDay: null == timeOfDay ? _self.timeOfDay : timeOfDay // ignore: cast_nullable_to_non_nullable
as TaskTimeOfDayFilter,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskFilterState].
extension TaskFilterStatePatterns on TaskFilterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskFilterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskFilterState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskFilterState value)  $default,){
final _that = this;
switch (_that) {
case _TaskFilterState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskFilterState value)?  $default,){
final _that = this;
switch (_that) {
case _TaskFilterState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TaskQuickFilter quickFilter,  TaskPriority priority,  TaskStatusFilter status,  TaskTimeOfDayFilter timeOfDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskFilterState() when $default != null:
return $default(_that.quickFilter,_that.priority,_that.status,_that.timeOfDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TaskQuickFilter quickFilter,  TaskPriority priority,  TaskStatusFilter status,  TaskTimeOfDayFilter timeOfDay)  $default,) {final _that = this;
switch (_that) {
case _TaskFilterState():
return $default(_that.quickFilter,_that.priority,_that.status,_that.timeOfDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TaskQuickFilter quickFilter,  TaskPriority priority,  TaskStatusFilter status,  TaskTimeOfDayFilter timeOfDay)?  $default,) {final _that = this;
switch (_that) {
case _TaskFilterState() when $default != null:
return $default(_that.quickFilter,_that.priority,_that.status,_that.timeOfDay);case _:
  return null;

}
}

}

/// @nodoc


class _TaskFilterState extends TaskFilterState {
  const _TaskFilterState({this.quickFilter = TaskQuickFilter.allTasks, this.priority = TaskPriority.all, this.status = TaskStatusFilter.all, this.timeOfDay = TaskTimeOfDayFilter.all}): super._();
  

@override@JsonKey() final  TaskQuickFilter quickFilter;
@override@JsonKey() final  TaskPriority priority;
@override@JsonKey() final  TaskStatusFilter status;
@override@JsonKey() final  TaskTimeOfDayFilter timeOfDay;

/// Create a copy of TaskFilterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskFilterStateCopyWith<_TaskFilterState> get copyWith => __$TaskFilterStateCopyWithImpl<_TaskFilterState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskFilterState&&(identical(other.quickFilter, quickFilter) || other.quickFilter == quickFilter)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.status, status) || other.status == status)&&(identical(other.timeOfDay, timeOfDay) || other.timeOfDay == timeOfDay));
}


@override
int get hashCode => Object.hash(runtimeType,quickFilter,priority,status,timeOfDay);

@override
String toString() {
  return 'TaskFilterState(quickFilter: $quickFilter, priority: $priority, status: $status, timeOfDay: $timeOfDay)';
}


}

/// @nodoc
abstract mixin class _$TaskFilterStateCopyWith<$Res> implements $TaskFilterStateCopyWith<$Res> {
  factory _$TaskFilterStateCopyWith(_TaskFilterState value, $Res Function(_TaskFilterState) _then) = __$TaskFilterStateCopyWithImpl;
@override @useResult
$Res call({
 TaskQuickFilter quickFilter, TaskPriority priority, TaskStatusFilter status, TaskTimeOfDayFilter timeOfDay
});




}
/// @nodoc
class __$TaskFilterStateCopyWithImpl<$Res>
    implements _$TaskFilterStateCopyWith<$Res> {
  __$TaskFilterStateCopyWithImpl(this._self, this._then);

  final _TaskFilterState _self;
  final $Res Function(_TaskFilterState) _then;

/// Create a copy of TaskFilterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quickFilter = null,Object? priority = null,Object? status = null,Object? timeOfDay = null,}) {
  return _then(_TaskFilterState(
quickFilter: null == quickFilter ? _self.quickFilter : quickFilter // ignore: cast_nullable_to_non_nullable
as TaskQuickFilter,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskStatusFilter,timeOfDay: null == timeOfDay ? _self.timeOfDay : timeOfDay // ignore: cast_nullable_to_non_nullable
as TaskTimeOfDayFilter,
  ));
}


}

// dart format on
