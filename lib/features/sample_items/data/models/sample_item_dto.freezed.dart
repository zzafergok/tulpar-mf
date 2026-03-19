// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sample_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SampleItemDto {

 String get id; String get title; String get summary; bool get isEnabled; DateTime get updatedAt;
/// Create a copy of SampleItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SampleItemDtoCopyWith<SampleItemDto> get copyWith => _$SampleItemDtoCopyWithImpl<SampleItemDto>(this as SampleItemDto, _$identity);

  /// Serializes this SampleItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SampleItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,summary,isEnabled,updatedAt);

@override
String toString() {
  return 'SampleItemDto(id: $id, title: $title, summary: $summary, isEnabled: $isEnabled, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $SampleItemDtoCopyWith<$Res>  {
  factory $SampleItemDtoCopyWith(SampleItemDto value, $Res Function(SampleItemDto) _then) = _$SampleItemDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String summary, bool isEnabled, DateTime updatedAt
});




}
/// @nodoc
class _$SampleItemDtoCopyWithImpl<$Res>
    implements $SampleItemDtoCopyWith<$Res> {
  _$SampleItemDtoCopyWithImpl(this._self, this._then);

  final SampleItemDto _self;
  final $Res Function(SampleItemDto) _then;

/// Create a copy of SampleItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? summary = null,Object? isEnabled = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SampleItemDto].
extension SampleItemDtoPatterns on SampleItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SampleItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SampleItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SampleItemDto value)  $default,){
final _that = this;
switch (_that) {
case _SampleItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SampleItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _SampleItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String summary,  bool isEnabled,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SampleItemDto() when $default != null:
return $default(_that.id,_that.title,_that.summary,_that.isEnabled,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String summary,  bool isEnabled,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SampleItemDto():
return $default(_that.id,_that.title,_that.summary,_that.isEnabled,_that.updatedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String summary,  bool isEnabled,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SampleItemDto() when $default != null:
return $default(_that.id,_that.title,_that.summary,_that.isEnabled,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SampleItemDto implements SampleItemDto {
  const _SampleItemDto({required this.id, required this.title, required this.summary, required this.isEnabled, required this.updatedAt});
  factory _SampleItemDto.fromJson(Map<String, dynamic> json) => _$SampleItemDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String summary;
@override final  bool isEnabled;
@override final  DateTime updatedAt;

/// Create a copy of SampleItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SampleItemDtoCopyWith<_SampleItemDto> get copyWith => __$SampleItemDtoCopyWithImpl<_SampleItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SampleItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SampleItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,summary,isEnabled,updatedAt);

@override
String toString() {
  return 'SampleItemDto(id: $id, title: $title, summary: $summary, isEnabled: $isEnabled, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SampleItemDtoCopyWith<$Res> implements $SampleItemDtoCopyWith<$Res> {
  factory _$SampleItemDtoCopyWith(_SampleItemDto value, $Res Function(_SampleItemDto) _then) = __$SampleItemDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String summary, bool isEnabled, DateTime updatedAt
});




}
/// @nodoc
class __$SampleItemDtoCopyWithImpl<$Res>
    implements _$SampleItemDtoCopyWith<$Res> {
  __$SampleItemDtoCopyWithImpl(this._self, this._then);

  final _SampleItemDto _self;
  final $Res Function(_SampleItemDto) _then;

/// Create a copy of SampleItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? summary = null,Object? isEnabled = null,Object? updatedAt = null,}) {
  return _then(_SampleItemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
