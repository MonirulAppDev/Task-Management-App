// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deadline_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeadlineDto {

 int get daysOverdue; String get taskName; String get projectName;
/// Create a copy of DeadlineDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeadlineDtoCopyWith<DeadlineDto> get copyWith => _$DeadlineDtoCopyWithImpl<DeadlineDto>(this as DeadlineDto, _$identity);

  /// Serializes this DeadlineDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeadlineDto&&(identical(other.daysOverdue, daysOverdue) || other.daysOverdue == daysOverdue)&&(identical(other.taskName, taskName) || other.taskName == taskName)&&(identical(other.projectName, projectName) || other.projectName == projectName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,daysOverdue,taskName,projectName);

@override
String toString() {
  return 'DeadlineDto(daysOverdue: $daysOverdue, taskName: $taskName, projectName: $projectName)';
}


}

/// @nodoc
abstract mixin class $DeadlineDtoCopyWith<$Res>  {
  factory $DeadlineDtoCopyWith(DeadlineDto value, $Res Function(DeadlineDto) _then) = _$DeadlineDtoCopyWithImpl;
@useResult
$Res call({
 int daysOverdue, String taskName, String projectName
});




}
/// @nodoc
class _$DeadlineDtoCopyWithImpl<$Res>
    implements $DeadlineDtoCopyWith<$Res> {
  _$DeadlineDtoCopyWithImpl(this._self, this._then);

  final DeadlineDto _self;
  final $Res Function(DeadlineDto) _then;

/// Create a copy of DeadlineDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? daysOverdue = null,Object? taskName = null,Object? projectName = null,}) {
  return _then(_self.copyWith(
daysOverdue: null == daysOverdue ? _self.daysOverdue : daysOverdue // ignore: cast_nullable_to_non_nullable
as int,taskName: null == taskName ? _self.taskName : taskName // ignore: cast_nullable_to_non_nullable
as String,projectName: null == projectName ? _self.projectName : projectName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DeadlineDto].
extension DeadlineDtoPatterns on DeadlineDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeadlineDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeadlineDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeadlineDto value)  $default,){
final _that = this;
switch (_that) {
case _DeadlineDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeadlineDto value)?  $default,){
final _that = this;
switch (_that) {
case _DeadlineDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int daysOverdue,  String taskName,  String projectName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeadlineDto() when $default != null:
return $default(_that.daysOverdue,_that.taskName,_that.projectName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int daysOverdue,  String taskName,  String projectName)  $default,) {final _that = this;
switch (_that) {
case _DeadlineDto():
return $default(_that.daysOverdue,_that.taskName,_that.projectName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int daysOverdue,  String taskName,  String projectName)?  $default,) {final _that = this;
switch (_that) {
case _DeadlineDto() when $default != null:
return $default(_that.daysOverdue,_that.taskName,_that.projectName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeadlineDto extends DeadlineDto {
  const _DeadlineDto({required this.daysOverdue, required this.taskName, required this.projectName}): super._();
  factory _DeadlineDto.fromJson(Map<String, dynamic> json) => _$DeadlineDtoFromJson(json);

@override final  int daysOverdue;
@override final  String taskName;
@override final  String projectName;

/// Create a copy of DeadlineDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeadlineDtoCopyWith<_DeadlineDto> get copyWith => __$DeadlineDtoCopyWithImpl<_DeadlineDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeadlineDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeadlineDto&&(identical(other.daysOverdue, daysOverdue) || other.daysOverdue == daysOverdue)&&(identical(other.taskName, taskName) || other.taskName == taskName)&&(identical(other.projectName, projectName) || other.projectName == projectName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,daysOverdue,taskName,projectName);

@override
String toString() {
  return 'DeadlineDto(daysOverdue: $daysOverdue, taskName: $taskName, projectName: $projectName)';
}


}

/// @nodoc
abstract mixin class _$DeadlineDtoCopyWith<$Res> implements $DeadlineDtoCopyWith<$Res> {
  factory _$DeadlineDtoCopyWith(_DeadlineDto value, $Res Function(_DeadlineDto) _then) = __$DeadlineDtoCopyWithImpl;
@override @useResult
$Res call({
 int daysOverdue, String taskName, String projectName
});




}
/// @nodoc
class __$DeadlineDtoCopyWithImpl<$Res>
    implements _$DeadlineDtoCopyWith<$Res> {
  __$DeadlineDtoCopyWithImpl(this._self, this._then);

  final _DeadlineDto _self;
  final $Res Function(_DeadlineDto) _then;

/// Create a copy of DeadlineDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? daysOverdue = null,Object? taskName = null,Object? projectName = null,}) {
  return _then(_DeadlineDto(
daysOverdue: null == daysOverdue ? _self.daysOverdue : daysOverdue // ignore: cast_nullable_to_non_nullable
as int,taskName: null == taskName ? _self.taskName : taskName // ignore: cast_nullable_to_non_nullable
as String,projectName: null == projectName ? _self.projectName : projectName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
