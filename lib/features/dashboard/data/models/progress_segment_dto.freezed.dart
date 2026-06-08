// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progress_segment_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProgressSegmentDto {

 double get percentage; String get colorHex;
/// Create a copy of ProgressSegmentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressSegmentDtoCopyWith<ProgressSegmentDto> get copyWith => _$ProgressSegmentDtoCopyWithImpl<ProgressSegmentDto>(this as ProgressSegmentDto, _$identity);

  /// Serializes this ProgressSegmentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressSegmentDto&&(identical(other.percentage, percentage) || other.percentage == percentage)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,percentage,colorHex);

@override
String toString() {
  return 'ProgressSegmentDto(percentage: $percentage, colorHex: $colorHex)';
}


}

/// @nodoc
abstract mixin class $ProgressSegmentDtoCopyWith<$Res>  {
  factory $ProgressSegmentDtoCopyWith(ProgressSegmentDto value, $Res Function(ProgressSegmentDto) _then) = _$ProgressSegmentDtoCopyWithImpl;
@useResult
$Res call({
 double percentage, String colorHex
});




}
/// @nodoc
class _$ProgressSegmentDtoCopyWithImpl<$Res>
    implements $ProgressSegmentDtoCopyWith<$Res> {
  _$ProgressSegmentDtoCopyWithImpl(this._self, this._then);

  final ProgressSegmentDto _self;
  final $Res Function(ProgressSegmentDto) _then;

/// Create a copy of ProgressSegmentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? percentage = null,Object? colorHex = null,}) {
  return _then(_self.copyWith(
percentage: null == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as double,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgressSegmentDto].
extension ProgressSegmentDtoPatterns on ProgressSegmentDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressSegmentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressSegmentDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressSegmentDto value)  $default,){
final _that = this;
switch (_that) {
case _ProgressSegmentDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressSegmentDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressSegmentDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double percentage,  String colorHex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressSegmentDto() when $default != null:
return $default(_that.percentage,_that.colorHex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double percentage,  String colorHex)  $default,) {final _that = this;
switch (_that) {
case _ProgressSegmentDto():
return $default(_that.percentage,_that.colorHex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double percentage,  String colorHex)?  $default,) {final _that = this;
switch (_that) {
case _ProgressSegmentDto() when $default != null:
return $default(_that.percentage,_that.colorHex);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProgressSegmentDto extends ProgressSegmentDto {
  const _ProgressSegmentDto({required this.percentage, required this.colorHex}): super._();
  factory _ProgressSegmentDto.fromJson(Map<String, dynamic> json) => _$ProgressSegmentDtoFromJson(json);

@override final  double percentage;
@override final  String colorHex;

/// Create a copy of ProgressSegmentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressSegmentDtoCopyWith<_ProgressSegmentDto> get copyWith => __$ProgressSegmentDtoCopyWithImpl<_ProgressSegmentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgressSegmentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressSegmentDto&&(identical(other.percentage, percentage) || other.percentage == percentage)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,percentage,colorHex);

@override
String toString() {
  return 'ProgressSegmentDto(percentage: $percentage, colorHex: $colorHex)';
}


}

/// @nodoc
abstract mixin class _$ProgressSegmentDtoCopyWith<$Res> implements $ProgressSegmentDtoCopyWith<$Res> {
  factory _$ProgressSegmentDtoCopyWith(_ProgressSegmentDto value, $Res Function(_ProgressSegmentDto) _then) = __$ProgressSegmentDtoCopyWithImpl;
@override @useResult
$Res call({
 double percentage, String colorHex
});




}
/// @nodoc
class __$ProgressSegmentDtoCopyWithImpl<$Res>
    implements _$ProgressSegmentDtoCopyWith<$Res> {
  __$ProgressSegmentDtoCopyWithImpl(this._self, this._then);

  final _ProgressSegmentDto _self;
  final $Res Function(_ProgressSegmentDto) _then;

/// Create a copy of ProgressSegmentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? percentage = null,Object? colorHex = null,}) {
  return _then(_ProgressSegmentDto(
percentage: null == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as double,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
