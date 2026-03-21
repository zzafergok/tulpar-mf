// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'priority_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PriorityTask {

 String get id; String get title; String get project; String get scheduledTime; bool get isPriority;
/// Create a copy of PriorityTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriorityTaskCopyWith<PriorityTask> get copyWith => _$PriorityTaskCopyWithImpl<PriorityTask>(this as PriorityTask, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriorityTask&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.project, project) || other.project == project)&&(identical(other.scheduledTime, scheduledTime) || other.scheduledTime == scheduledTime)&&(identical(other.isPriority, isPriority) || other.isPriority == isPriority));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,project,scheduledTime,isPriority);

@override
String toString() {
  return 'PriorityTask(id: $id, title: $title, project: $project, scheduledTime: $scheduledTime, isPriority: $isPriority)';
}


}

/// @nodoc
abstract mixin class $PriorityTaskCopyWith<$Res>  {
  factory $PriorityTaskCopyWith(PriorityTask value, $Res Function(PriorityTask) _then) = _$PriorityTaskCopyWithImpl;
@useResult
$Res call({
 String id, String title, String project, String scheduledTime, bool isPriority
});




}
/// @nodoc
class _$PriorityTaskCopyWithImpl<$Res>
    implements $PriorityTaskCopyWith<$Res> {
  _$PriorityTaskCopyWithImpl(this._self, this._then);

  final PriorityTask _self;
  final $Res Function(PriorityTask) _then;

/// Create a copy of PriorityTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? project = null,Object? scheduledTime = null,Object? isPriority = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as String,scheduledTime: null == scheduledTime ? _self.scheduledTime : scheduledTime // ignore: cast_nullable_to_non_nullable
as String,isPriority: null == isPriority ? _self.isPriority : isPriority // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PriorityTask].
extension PriorityTaskPatterns on PriorityTask {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriorityTask value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriorityTask() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriorityTask value)  $default,){
final _that = this;
switch (_that) {
case _PriorityTask():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriorityTask value)?  $default,){
final _that = this;
switch (_that) {
case _PriorityTask() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String project,  String scheduledTime,  bool isPriority)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriorityTask() when $default != null:
return $default(_that.id,_that.title,_that.project,_that.scheduledTime,_that.isPriority);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String project,  String scheduledTime,  bool isPriority)  $default,) {final _that = this;
switch (_that) {
case _PriorityTask():
return $default(_that.id,_that.title,_that.project,_that.scheduledTime,_that.isPriority);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String project,  String scheduledTime,  bool isPriority)?  $default,) {final _that = this;
switch (_that) {
case _PriorityTask() when $default != null:
return $default(_that.id,_that.title,_that.project,_that.scheduledTime,_that.isPriority);case _:
  return null;

}
}

}

/// @nodoc


class _PriorityTask implements PriorityTask {
  const _PriorityTask({required this.id, required this.title, required this.project, required this.scheduledTime, required this.isPriority});
  

@override final  String id;
@override final  String title;
@override final  String project;
@override final  String scheduledTime;
@override final  bool isPriority;

/// Create a copy of PriorityTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriorityTaskCopyWith<_PriorityTask> get copyWith => __$PriorityTaskCopyWithImpl<_PriorityTask>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriorityTask&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.project, project) || other.project == project)&&(identical(other.scheduledTime, scheduledTime) || other.scheduledTime == scheduledTime)&&(identical(other.isPriority, isPriority) || other.isPriority == isPriority));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,project,scheduledTime,isPriority);

@override
String toString() {
  return 'PriorityTask(id: $id, title: $title, project: $project, scheduledTime: $scheduledTime, isPriority: $isPriority)';
}


}

/// @nodoc
abstract mixin class _$PriorityTaskCopyWith<$Res> implements $PriorityTaskCopyWith<$Res> {
  factory _$PriorityTaskCopyWith(_PriorityTask value, $Res Function(_PriorityTask) _then) = __$PriorityTaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String project, String scheduledTime, bool isPriority
});




}
/// @nodoc
class __$PriorityTaskCopyWithImpl<$Res>
    implements _$PriorityTaskCopyWith<$Res> {
  __$PriorityTaskCopyWithImpl(this._self, this._then);

  final _PriorityTask _self;
  final $Res Function(_PriorityTask) _then;

/// Create a copy of PriorityTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? project = null,Object? scheduledTime = null,Object? isPriority = null,}) {
  return _then(_PriorityTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,project: null == project ? _self.project : project // ignore: cast_nullable_to_non_nullable
as String,scheduledTime: null == scheduledTime ? _self.scheduledTime : scheduledTime // ignore: cast_nullable_to_non_nullable
as String,isPriority: null == isPriority ? _self.isPriority : isPriority // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
