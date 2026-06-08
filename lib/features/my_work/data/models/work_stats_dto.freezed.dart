// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'work_stats_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkStatsDto {

 int get totalTasks; int get completedTasks; int get inProgressTasks; int get overdueTasks;
/// Create a copy of WorkStatsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkStatsDtoCopyWith<WorkStatsDto> get copyWith => _$WorkStatsDtoCopyWithImpl<WorkStatsDto>(this as WorkStatsDto, _$identity);

  /// Serializes this WorkStatsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkStatsDto&&(identical(other.totalTasks, totalTasks) || other.totalTasks == totalTasks)&&(identical(other.completedTasks, completedTasks) || other.completedTasks == completedTasks)&&(identical(other.inProgressTasks, inProgressTasks) || other.inProgressTasks == inProgressTasks)&&(identical(other.overdueTasks, overdueTasks) || other.overdueTasks == overdueTasks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalTasks,completedTasks,inProgressTasks,overdueTasks);

@override
String toString() {
  return 'WorkStatsDto(totalTasks: $totalTasks, completedTasks: $completedTasks, inProgressTasks: $inProgressTasks, overdueTasks: $overdueTasks)';
}


}

/// @nodoc
abstract mixin class $WorkStatsDtoCopyWith<$Res>  {
  factory $WorkStatsDtoCopyWith(WorkStatsDto value, $Res Function(WorkStatsDto) _then) = _$WorkStatsDtoCopyWithImpl;
@useResult
$Res call({
 int totalTasks, int completedTasks, int inProgressTasks, int overdueTasks
});




}
/// @nodoc
class _$WorkStatsDtoCopyWithImpl<$Res>
    implements $WorkStatsDtoCopyWith<$Res> {
  _$WorkStatsDtoCopyWithImpl(this._self, this._then);

  final WorkStatsDto _self;
  final $Res Function(WorkStatsDto) _then;

/// Create a copy of WorkStatsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalTasks = null,Object? completedTasks = null,Object? inProgressTasks = null,Object? overdueTasks = null,}) {
  return _then(_self.copyWith(
totalTasks: null == totalTasks ? _self.totalTasks : totalTasks // ignore: cast_nullable_to_non_nullable
as int,completedTasks: null == completedTasks ? _self.completedTasks : completedTasks // ignore: cast_nullable_to_non_nullable
as int,inProgressTasks: null == inProgressTasks ? _self.inProgressTasks : inProgressTasks // ignore: cast_nullable_to_non_nullable
as int,overdueTasks: null == overdueTasks ? _self.overdueTasks : overdueTasks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkStatsDto].
extension WorkStatsDtoPatterns on WorkStatsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkStatsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkStatsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkStatsDto value)  $default,){
final _that = this;
switch (_that) {
case _WorkStatsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkStatsDto value)?  $default,){
final _that = this;
switch (_that) {
case _WorkStatsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalTasks,  int completedTasks,  int inProgressTasks,  int overdueTasks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkStatsDto() when $default != null:
return $default(_that.totalTasks,_that.completedTasks,_that.inProgressTasks,_that.overdueTasks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalTasks,  int completedTasks,  int inProgressTasks,  int overdueTasks)  $default,) {final _that = this;
switch (_that) {
case _WorkStatsDto():
return $default(_that.totalTasks,_that.completedTasks,_that.inProgressTasks,_that.overdueTasks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalTasks,  int completedTasks,  int inProgressTasks,  int overdueTasks)?  $default,) {final _that = this;
switch (_that) {
case _WorkStatsDto() when $default != null:
return $default(_that.totalTasks,_that.completedTasks,_that.inProgressTasks,_that.overdueTasks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkStatsDto extends WorkStatsDto {
  const _WorkStatsDto({required this.totalTasks, required this.completedTasks, required this.inProgressTasks, required this.overdueTasks}): super._();
  factory _WorkStatsDto.fromJson(Map<String, dynamic> json) => _$WorkStatsDtoFromJson(json);

@override final  int totalTasks;
@override final  int completedTasks;
@override final  int inProgressTasks;
@override final  int overdueTasks;

/// Create a copy of WorkStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkStatsDtoCopyWith<_WorkStatsDto> get copyWith => __$WorkStatsDtoCopyWithImpl<_WorkStatsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkStatsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkStatsDto&&(identical(other.totalTasks, totalTasks) || other.totalTasks == totalTasks)&&(identical(other.completedTasks, completedTasks) || other.completedTasks == completedTasks)&&(identical(other.inProgressTasks, inProgressTasks) || other.inProgressTasks == inProgressTasks)&&(identical(other.overdueTasks, overdueTasks) || other.overdueTasks == overdueTasks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalTasks,completedTasks,inProgressTasks,overdueTasks);

@override
String toString() {
  return 'WorkStatsDto(totalTasks: $totalTasks, completedTasks: $completedTasks, inProgressTasks: $inProgressTasks, overdueTasks: $overdueTasks)';
}


}

/// @nodoc
abstract mixin class _$WorkStatsDtoCopyWith<$Res> implements $WorkStatsDtoCopyWith<$Res> {
  factory _$WorkStatsDtoCopyWith(_WorkStatsDto value, $Res Function(_WorkStatsDto) _then) = __$WorkStatsDtoCopyWithImpl;
@override @useResult
$Res call({
 int totalTasks, int completedTasks, int inProgressTasks, int overdueTasks
});




}
/// @nodoc
class __$WorkStatsDtoCopyWithImpl<$Res>
    implements _$WorkStatsDtoCopyWith<$Res> {
  __$WorkStatsDtoCopyWithImpl(this._self, this._then);

  final _WorkStatsDto _self;
  final $Res Function(_WorkStatsDto) _then;

/// Create a copy of WorkStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalTasks = null,Object? completedTasks = null,Object? inProgressTasks = null,Object? overdueTasks = null,}) {
  return _then(_WorkStatsDto(
totalTasks: null == totalTasks ? _self.totalTasks : totalTasks // ignore: cast_nullable_to_non_nullable
as int,completedTasks: null == completedTasks ? _self.completedTasks : completedTasks // ignore: cast_nullable_to_non_nullable
as int,inProgressTasks: null == inProgressTasks ? _self.inProgressTasks : inProgressTasks // ignore: cast_nullable_to_non_nullable
as int,overdueTasks: null == overdueTasks ? _self.overdueTasks : overdueTasks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
