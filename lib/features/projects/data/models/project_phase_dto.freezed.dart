// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_phase_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectPhaseDto {

 String get name; int get percentage;
/// Create a copy of ProjectPhaseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectPhaseDtoCopyWith<ProjectPhaseDto> get copyWith => _$ProjectPhaseDtoCopyWithImpl<ProjectPhaseDto>(this as ProjectPhaseDto, _$identity);

  /// Serializes this ProjectPhaseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectPhaseDto&&(identical(other.name, name) || other.name == name)&&(identical(other.percentage, percentage) || other.percentage == percentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,percentage);

@override
String toString() {
  return 'ProjectPhaseDto(name: $name, percentage: $percentage)';
}


}

/// @nodoc
abstract mixin class $ProjectPhaseDtoCopyWith<$Res>  {
  factory $ProjectPhaseDtoCopyWith(ProjectPhaseDto value, $Res Function(ProjectPhaseDto) _then) = _$ProjectPhaseDtoCopyWithImpl;
@useResult
$Res call({
 String name, int percentage
});




}
/// @nodoc
class _$ProjectPhaseDtoCopyWithImpl<$Res>
    implements $ProjectPhaseDtoCopyWith<$Res> {
  _$ProjectPhaseDtoCopyWithImpl(this._self, this._then);

  final ProjectPhaseDto _self;
  final $Res Function(ProjectPhaseDto) _then;

/// Create a copy of ProjectPhaseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? percentage = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,percentage: null == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectPhaseDto].
extension ProjectPhaseDtoPatterns on ProjectPhaseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProjectPhaseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProjectPhaseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProjectPhaseDto value)  $default,){
final _that = this;
switch (_that) {
case _ProjectPhaseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProjectPhaseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProjectPhaseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int percentage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProjectPhaseDto() when $default != null:
return $default(_that.name,_that.percentage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int percentage)  $default,) {final _that = this;
switch (_that) {
case _ProjectPhaseDto():
return $default(_that.name,_that.percentage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int percentage)?  $default,) {final _that = this;
switch (_that) {
case _ProjectPhaseDto() when $default != null:
return $default(_that.name,_that.percentage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProjectPhaseDto extends ProjectPhaseDto {
  const _ProjectPhaseDto({required this.name, required this.percentage}): super._();
  factory _ProjectPhaseDto.fromJson(Map<String, dynamic> json) => _$ProjectPhaseDtoFromJson(json);

@override final  String name;
@override final  int percentage;

/// Create a copy of ProjectPhaseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProjectPhaseDtoCopyWith<_ProjectPhaseDto> get copyWith => __$ProjectPhaseDtoCopyWithImpl<_ProjectPhaseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProjectPhaseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProjectPhaseDto&&(identical(other.name, name) || other.name == name)&&(identical(other.percentage, percentage) || other.percentage == percentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,percentage);

@override
String toString() {
  return 'ProjectPhaseDto(name: $name, percentage: $percentage)';
}


}

/// @nodoc
abstract mixin class _$ProjectPhaseDtoCopyWith<$Res> implements $ProjectPhaseDtoCopyWith<$Res> {
  factory _$ProjectPhaseDtoCopyWith(_ProjectPhaseDto value, $Res Function(_ProjectPhaseDto) _then) = __$ProjectPhaseDtoCopyWithImpl;
@override @useResult
$Res call({
 String name, int percentage
});




}
/// @nodoc
class __$ProjectPhaseDtoCopyWithImpl<$Res>
    implements _$ProjectPhaseDtoCopyWith<$Res> {
  __$ProjectPhaseDtoCopyWithImpl(this._self, this._then);

  final _ProjectPhaseDto _self;
  final $Res Function(_ProjectPhaseDto) _then;

/// Create a copy of ProjectPhaseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? percentage = null,}) {
  return _then(_ProjectPhaseDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,percentage: null == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
