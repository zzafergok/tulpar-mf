// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskItem {

 String get id; String get title; String get subtitle; String get timeLabel; int get hour; String get iconKey; String get iconColorHex; TaskPriority get priority; TaskWorkflowStatus get workflowStatus; bool get isCompleted;
/// Create a copy of TaskItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskItemCopyWith<TaskItem> get copyWith => _$TaskItemCopyWithImpl<TaskItem>(this as TaskItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.timeLabel, timeLabel) || other.timeLabel == timeLabel)&&(identical(other.hour, hour) || other.hour == hour)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.iconColorHex, iconColorHex) || other.iconColorHex == iconColorHex)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.workflowStatus, workflowStatus) || other.workflowStatus == workflowStatus)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,subtitle,timeLabel,hour,iconKey,iconColorHex,priority,workflowStatus,isCompleted);

@override
String toString() {
  return 'TaskItem(id: $id, title: $title, subtitle: $subtitle, timeLabel: $timeLabel, hour: $hour, iconKey: $iconKey, iconColorHex: $iconColorHex, priority: $priority, workflowStatus: $workflowStatus, isCompleted: $isCompleted)';
}


}

/// @nodoc
abstract mixin class $TaskItemCopyWith<$Res>  {
  factory $TaskItemCopyWith(TaskItem value, $Res Function(TaskItem) _then) = _$TaskItemCopyWithImpl;
@useResult
$Res call({
 String id, String title, String subtitle, String timeLabel, int hour, String iconKey, String iconColorHex, TaskPriority priority, TaskWorkflowStatus workflowStatus, bool isCompleted
});




}
/// @nodoc
class _$TaskItemCopyWithImpl<$Res>
    implements $TaskItemCopyWith<$Res> {
  _$TaskItemCopyWithImpl(this._self, this._then);

  final TaskItem _self;
  final $Res Function(TaskItem) _then;

/// Create a copy of TaskItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? subtitle = null,Object? timeLabel = null,Object? hour = null,Object? iconKey = null,Object? iconColorHex = null,Object? priority = null,Object? workflowStatus = null,Object? isCompleted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,timeLabel: null == timeLabel ? _self.timeLabel : timeLabel // ignore: cast_nullable_to_non_nullable
as String,hour: null == hour ? _self.hour : hour // ignore: cast_nullable_to_non_nullable
as int,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,iconColorHex: null == iconColorHex ? _self.iconColorHex : iconColorHex // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,workflowStatus: null == workflowStatus ? _self.workflowStatus : workflowStatus // ignore: cast_nullable_to_non_nullable
as TaskWorkflowStatus,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskItem].
extension TaskItemPatterns on TaskItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskItem value)  $default,){
final _that = this;
switch (_that) {
case _TaskItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskItem value)?  $default,){
final _that = this;
switch (_that) {
case _TaskItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String subtitle,  String timeLabel,  int hour,  String iconKey,  String iconColorHex,  TaskPriority priority,  TaskWorkflowStatus workflowStatus,  bool isCompleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskItem() when $default != null:
return $default(_that.id,_that.title,_that.subtitle,_that.timeLabel,_that.hour,_that.iconKey,_that.iconColorHex,_that.priority,_that.workflowStatus,_that.isCompleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String subtitle,  String timeLabel,  int hour,  String iconKey,  String iconColorHex,  TaskPriority priority,  TaskWorkflowStatus workflowStatus,  bool isCompleted)  $default,) {final _that = this;
switch (_that) {
case _TaskItem():
return $default(_that.id,_that.title,_that.subtitle,_that.timeLabel,_that.hour,_that.iconKey,_that.iconColorHex,_that.priority,_that.workflowStatus,_that.isCompleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String subtitle,  String timeLabel,  int hour,  String iconKey,  String iconColorHex,  TaskPriority priority,  TaskWorkflowStatus workflowStatus,  bool isCompleted)?  $default,) {final _that = this;
switch (_that) {
case _TaskItem() when $default != null:
return $default(_that.id,_that.title,_that.subtitle,_that.timeLabel,_that.hour,_that.iconKey,_that.iconColorHex,_that.priority,_that.workflowStatus,_that.isCompleted);case _:
  return null;

}
}

}

/// @nodoc


class _TaskItem implements TaskItem {
  const _TaskItem({required this.id, required this.title, required this.subtitle, required this.timeLabel, required this.hour, required this.iconKey, required this.iconColorHex, required this.priority, required this.workflowStatus, this.isCompleted = false});
  

@override final  String id;
@override final  String title;
@override final  String subtitle;
@override final  String timeLabel;
@override final  int hour;
@override final  String iconKey;
@override final  String iconColorHex;
@override final  TaskPriority priority;
@override final  TaskWorkflowStatus workflowStatus;
@override@JsonKey() final  bool isCompleted;

/// Create a copy of TaskItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskItemCopyWith<_TaskItem> get copyWith => __$TaskItemCopyWithImpl<_TaskItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.timeLabel, timeLabel) || other.timeLabel == timeLabel)&&(identical(other.hour, hour) || other.hour == hour)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.iconColorHex, iconColorHex) || other.iconColorHex == iconColorHex)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.workflowStatus, workflowStatus) || other.workflowStatus == workflowStatus)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,subtitle,timeLabel,hour,iconKey,iconColorHex,priority,workflowStatus,isCompleted);

@override
String toString() {
  return 'TaskItem(id: $id, title: $title, subtitle: $subtitle, timeLabel: $timeLabel, hour: $hour, iconKey: $iconKey, iconColorHex: $iconColorHex, priority: $priority, workflowStatus: $workflowStatus, isCompleted: $isCompleted)';
}


}

/// @nodoc
abstract mixin class _$TaskItemCopyWith<$Res> implements $TaskItemCopyWith<$Res> {
  factory _$TaskItemCopyWith(_TaskItem value, $Res Function(_TaskItem) _then) = __$TaskItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String subtitle, String timeLabel, int hour, String iconKey, String iconColorHex, TaskPriority priority, TaskWorkflowStatus workflowStatus, bool isCompleted
});




}
/// @nodoc
class __$TaskItemCopyWithImpl<$Res>
    implements _$TaskItemCopyWith<$Res> {
  __$TaskItemCopyWithImpl(this._self, this._then);

  final _TaskItem _self;
  final $Res Function(_TaskItem) _then;

/// Create a copy of TaskItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? subtitle = null,Object? timeLabel = null,Object? hour = null,Object? iconKey = null,Object? iconColorHex = null,Object? priority = null,Object? workflowStatus = null,Object? isCompleted = null,}) {
  return _then(_TaskItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,timeLabel: null == timeLabel ? _self.timeLabel : timeLabel // ignore: cast_nullable_to_non_nullable
as String,hour: null == hour ? _self.hour : hour // ignore: cast_nullable_to_non_nullable
as int,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,iconColorHex: null == iconColorHex ? _self.iconColorHex : iconColorHex // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,workflowStatus: null == workflowStatus ? _self.workflowStatus : workflowStatus // ignore: cast_nullable_to_non_nullable
as TaskWorkflowStatus,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
