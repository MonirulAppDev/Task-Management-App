// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_distribution_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskDistributionDto {

 int get completed; int get inProgress; int get inReview; int get backlog;
/// Create a copy of TaskDistributionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskDistributionDtoCopyWith<TaskDistributionDto> get copyWith => _$TaskDistributionDtoCopyWithImpl<TaskDistributionDto>(this as TaskDistributionDto, _$identity);

  /// Serializes this TaskDistributionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskDistributionDto&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.inProgress, inProgress) || other.inProgress == inProgress)&&(identical(other.inReview, inReview) || other.inReview == inReview)&&(identical(other.backlog, backlog) || other.backlog == backlog));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,completed,inProgress,inReview,backlog);

@override
String toString() {
  return 'TaskDistributionDto(completed: $completed, inProgress: $inProgress, inReview: $inReview, backlog: $backlog)';
}


}

/// @nodoc
abstract mixin class $TaskDistributionDtoCopyWith<$Res>  {
  factory $TaskDistributionDtoCopyWith(TaskDistributionDto value, $Res Function(TaskDistributionDto) _then) = _$TaskDistributionDtoCopyWithImpl;
@useResult
$Res call({
 int completed, int inProgress, int inReview, int backlog
});




}
/// @nodoc
class _$TaskDistributionDtoCopyWithImpl<$Res>
    implements $TaskDistributionDtoCopyWith<$Res> {
  _$TaskDistributionDtoCopyWithImpl(this._self, this._then);

  final TaskDistributionDto _self;
  final $Res Function(TaskDistributionDto) _then;

/// Create a copy of TaskDistributionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? completed = null,Object? inProgress = null,Object? inReview = null,Object? backlog = null,}) {
  return _then(_self.copyWith(
completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as int,inProgress: null == inProgress ? _self.inProgress : inProgress // ignore: cast_nullable_to_non_nullable
as int,inReview: null == inReview ? _self.inReview : inReview // ignore: cast_nullable_to_non_nullable
as int,backlog: null == backlog ? _self.backlog : backlog // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskDistributionDto].
extension TaskDistributionDtoPatterns on TaskDistributionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskDistributionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskDistributionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskDistributionDto value)  $default,){
final _that = this;
switch (_that) {
case _TaskDistributionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskDistributionDto value)?  $default,){
final _that = this;
switch (_that) {
case _TaskDistributionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int completed,  int inProgress,  int inReview,  int backlog)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskDistributionDto() when $default != null:
return $default(_that.completed,_that.inProgress,_that.inReview,_that.backlog);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int completed,  int inProgress,  int inReview,  int backlog)  $default,) {final _that = this;
switch (_that) {
case _TaskDistributionDto():
return $default(_that.completed,_that.inProgress,_that.inReview,_that.backlog);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int completed,  int inProgress,  int inReview,  int backlog)?  $default,) {final _that = this;
switch (_that) {
case _TaskDistributionDto() when $default != null:
return $default(_that.completed,_that.inProgress,_that.inReview,_that.backlog);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskDistributionDto extends TaskDistributionDto {
  const _TaskDistributionDto({required this.completed, required this.inProgress, required this.inReview, required this.backlog}): super._();
  factory _TaskDistributionDto.fromJson(Map<String, dynamic> json) => _$TaskDistributionDtoFromJson(json);

@override final  int completed;
@override final  int inProgress;
@override final  int inReview;
@override final  int backlog;

/// Create a copy of TaskDistributionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskDistributionDtoCopyWith<_TaskDistributionDto> get copyWith => __$TaskDistributionDtoCopyWithImpl<_TaskDistributionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskDistributionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskDistributionDto&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.inProgress, inProgress) || other.inProgress == inProgress)&&(identical(other.inReview, inReview) || other.inReview == inReview)&&(identical(other.backlog, backlog) || other.backlog == backlog));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,completed,inProgress,inReview,backlog);

@override
String toString() {
  return 'TaskDistributionDto(completed: $completed, inProgress: $inProgress, inReview: $inReview, backlog: $backlog)';
}


}

/// @nodoc
abstract mixin class _$TaskDistributionDtoCopyWith<$Res> implements $TaskDistributionDtoCopyWith<$Res> {
  factory _$TaskDistributionDtoCopyWith(_TaskDistributionDto value, $Res Function(_TaskDistributionDto) _then) = __$TaskDistributionDtoCopyWithImpl;
@override @useResult
$Res call({
 int completed, int inProgress, int inReview, int backlog
});




}
/// @nodoc
class __$TaskDistributionDtoCopyWithImpl<$Res>
    implements _$TaskDistributionDtoCopyWith<$Res> {
  __$TaskDistributionDtoCopyWithImpl(this._self, this._then);

  final _TaskDistributionDto _self;
  final $Res Function(_TaskDistributionDto) _then;

/// Create a copy of TaskDistributionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? completed = null,Object? inProgress = null,Object? inReview = null,Object? backlog = null,}) {
  return _then(_TaskDistributionDto(
completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as int,inProgress: null == inProgress ? _self.inProgress : inProgress // ignore: cast_nullable_to_non_nullable
as int,inReview: null == inReview ? _self.inReview : inReview // ignore: cast_nullable_to_non_nullable
as int,backlog: null == backlog ? _self.backlog : backlog // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
