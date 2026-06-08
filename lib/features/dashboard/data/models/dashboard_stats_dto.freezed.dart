// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_stats_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardStatsDto {

 int get completionPercentage; DashboardStatItemDto get myTasks; DashboardStatItemDto get inProgress; DashboardStatItemDto get completed; DashboardStatItemDto get overdue;
/// Create a copy of DashboardStatsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardStatsDtoCopyWith<DashboardStatsDto> get copyWith => _$DashboardStatsDtoCopyWithImpl<DashboardStatsDto>(this as DashboardStatsDto, _$identity);

  /// Serializes this DashboardStatsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardStatsDto&&(identical(other.completionPercentage, completionPercentage) || other.completionPercentage == completionPercentage)&&(identical(other.myTasks, myTasks) || other.myTasks == myTasks)&&(identical(other.inProgress, inProgress) || other.inProgress == inProgress)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.overdue, overdue) || other.overdue == overdue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,completionPercentage,myTasks,inProgress,completed,overdue);

@override
String toString() {
  return 'DashboardStatsDto(completionPercentage: $completionPercentage, myTasks: $myTasks, inProgress: $inProgress, completed: $completed, overdue: $overdue)';
}


}

/// @nodoc
abstract mixin class $DashboardStatsDtoCopyWith<$Res>  {
  factory $DashboardStatsDtoCopyWith(DashboardStatsDto value, $Res Function(DashboardStatsDto) _then) = _$DashboardStatsDtoCopyWithImpl;
@useResult
$Res call({
 int completionPercentage, DashboardStatItemDto myTasks, DashboardStatItemDto inProgress, DashboardStatItemDto completed, DashboardStatItemDto overdue
});


$DashboardStatItemDtoCopyWith<$Res> get myTasks;$DashboardStatItemDtoCopyWith<$Res> get inProgress;$DashboardStatItemDtoCopyWith<$Res> get completed;$DashboardStatItemDtoCopyWith<$Res> get overdue;

}
/// @nodoc
class _$DashboardStatsDtoCopyWithImpl<$Res>
    implements $DashboardStatsDtoCopyWith<$Res> {
  _$DashboardStatsDtoCopyWithImpl(this._self, this._then);

  final DashboardStatsDto _self;
  final $Res Function(DashboardStatsDto) _then;

/// Create a copy of DashboardStatsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? completionPercentage = null,Object? myTasks = null,Object? inProgress = null,Object? completed = null,Object? overdue = null,}) {
  return _then(_self.copyWith(
completionPercentage: null == completionPercentage ? _self.completionPercentage : completionPercentage // ignore: cast_nullable_to_non_nullable
as int,myTasks: null == myTasks ? _self.myTasks : myTasks // ignore: cast_nullable_to_non_nullable
as DashboardStatItemDto,inProgress: null == inProgress ? _self.inProgress : inProgress // ignore: cast_nullable_to_non_nullable
as DashboardStatItemDto,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as DashboardStatItemDto,overdue: null == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as DashboardStatItemDto,
  ));
}
/// Create a copy of DashboardStatsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardStatItemDtoCopyWith<$Res> get myTasks {
  
  return $DashboardStatItemDtoCopyWith<$Res>(_self.myTasks, (value) {
    return _then(_self.copyWith(myTasks: value));
  });
}/// Create a copy of DashboardStatsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardStatItemDtoCopyWith<$Res> get inProgress {
  
  return $DashboardStatItemDtoCopyWith<$Res>(_self.inProgress, (value) {
    return _then(_self.copyWith(inProgress: value));
  });
}/// Create a copy of DashboardStatsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardStatItemDtoCopyWith<$Res> get completed {
  
  return $DashboardStatItemDtoCopyWith<$Res>(_self.completed, (value) {
    return _then(_self.copyWith(completed: value));
  });
}/// Create a copy of DashboardStatsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardStatItemDtoCopyWith<$Res> get overdue {
  
  return $DashboardStatItemDtoCopyWith<$Res>(_self.overdue, (value) {
    return _then(_self.copyWith(overdue: value));
  });
}
}


/// Adds pattern-matching-related methods to [DashboardStatsDto].
extension DashboardStatsDtoPatterns on DashboardStatsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardStatsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardStatsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardStatsDto value)  $default,){
final _that = this;
switch (_that) {
case _DashboardStatsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardStatsDto value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardStatsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int completionPercentage,  DashboardStatItemDto myTasks,  DashboardStatItemDto inProgress,  DashboardStatItemDto completed,  DashboardStatItemDto overdue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardStatsDto() when $default != null:
return $default(_that.completionPercentage,_that.myTasks,_that.inProgress,_that.completed,_that.overdue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int completionPercentage,  DashboardStatItemDto myTasks,  DashboardStatItemDto inProgress,  DashboardStatItemDto completed,  DashboardStatItemDto overdue)  $default,) {final _that = this;
switch (_that) {
case _DashboardStatsDto():
return $default(_that.completionPercentage,_that.myTasks,_that.inProgress,_that.completed,_that.overdue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int completionPercentage,  DashboardStatItemDto myTasks,  DashboardStatItemDto inProgress,  DashboardStatItemDto completed,  DashboardStatItemDto overdue)?  $default,) {final _that = this;
switch (_that) {
case _DashboardStatsDto() when $default != null:
return $default(_that.completionPercentage,_that.myTasks,_that.inProgress,_that.completed,_that.overdue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardStatsDto extends DashboardStatsDto {
  const _DashboardStatsDto({required this.completionPercentage, required this.myTasks, required this.inProgress, required this.completed, required this.overdue}): super._();
  factory _DashboardStatsDto.fromJson(Map<String, dynamic> json) => _$DashboardStatsDtoFromJson(json);

@override final  int completionPercentage;
@override final  DashboardStatItemDto myTasks;
@override final  DashboardStatItemDto inProgress;
@override final  DashboardStatItemDto completed;
@override final  DashboardStatItemDto overdue;

/// Create a copy of DashboardStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardStatsDtoCopyWith<_DashboardStatsDto> get copyWith => __$DashboardStatsDtoCopyWithImpl<_DashboardStatsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardStatsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardStatsDto&&(identical(other.completionPercentage, completionPercentage) || other.completionPercentage == completionPercentage)&&(identical(other.myTasks, myTasks) || other.myTasks == myTasks)&&(identical(other.inProgress, inProgress) || other.inProgress == inProgress)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.overdue, overdue) || other.overdue == overdue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,completionPercentage,myTasks,inProgress,completed,overdue);

@override
String toString() {
  return 'DashboardStatsDto(completionPercentage: $completionPercentage, myTasks: $myTasks, inProgress: $inProgress, completed: $completed, overdue: $overdue)';
}


}

/// @nodoc
abstract mixin class _$DashboardStatsDtoCopyWith<$Res> implements $DashboardStatsDtoCopyWith<$Res> {
  factory _$DashboardStatsDtoCopyWith(_DashboardStatsDto value, $Res Function(_DashboardStatsDto) _then) = __$DashboardStatsDtoCopyWithImpl;
@override @useResult
$Res call({
 int completionPercentage, DashboardStatItemDto myTasks, DashboardStatItemDto inProgress, DashboardStatItemDto completed, DashboardStatItemDto overdue
});


@override $DashboardStatItemDtoCopyWith<$Res> get myTasks;@override $DashboardStatItemDtoCopyWith<$Res> get inProgress;@override $DashboardStatItemDtoCopyWith<$Res> get completed;@override $DashboardStatItemDtoCopyWith<$Res> get overdue;

}
/// @nodoc
class __$DashboardStatsDtoCopyWithImpl<$Res>
    implements _$DashboardStatsDtoCopyWith<$Res> {
  __$DashboardStatsDtoCopyWithImpl(this._self, this._then);

  final _DashboardStatsDto _self;
  final $Res Function(_DashboardStatsDto) _then;

/// Create a copy of DashboardStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? completionPercentage = null,Object? myTasks = null,Object? inProgress = null,Object? completed = null,Object? overdue = null,}) {
  return _then(_DashboardStatsDto(
completionPercentage: null == completionPercentage ? _self.completionPercentage : completionPercentage // ignore: cast_nullable_to_non_nullable
as int,myTasks: null == myTasks ? _self.myTasks : myTasks // ignore: cast_nullable_to_non_nullable
as DashboardStatItemDto,inProgress: null == inProgress ? _self.inProgress : inProgress // ignore: cast_nullable_to_non_nullable
as DashboardStatItemDto,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as DashboardStatItemDto,overdue: null == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as DashboardStatItemDto,
  ));
}

/// Create a copy of DashboardStatsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardStatItemDtoCopyWith<$Res> get myTasks {
  
  return $DashboardStatItemDtoCopyWith<$Res>(_self.myTasks, (value) {
    return _then(_self.copyWith(myTasks: value));
  });
}/// Create a copy of DashboardStatsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardStatItemDtoCopyWith<$Res> get inProgress {
  
  return $DashboardStatItemDtoCopyWith<$Res>(_self.inProgress, (value) {
    return _then(_self.copyWith(inProgress: value));
  });
}/// Create a copy of DashboardStatsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardStatItemDtoCopyWith<$Res> get completed {
  
  return $DashboardStatItemDtoCopyWith<$Res>(_self.completed, (value) {
    return _then(_self.copyWith(completed: value));
  });
}/// Create a copy of DashboardStatsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardStatItemDtoCopyWith<$Res> get overdue {
  
  return $DashboardStatItemDtoCopyWith<$Res>(_self.overdue, (value) {
    return _then(_self.copyWith(overdue: value));
  });
}
}

// dart format on
