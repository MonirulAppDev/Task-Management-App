// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discipline_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DisciplineDto {

 String get name; int get count; String get colorHex;
/// Create a copy of DisciplineDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisciplineDtoCopyWith<DisciplineDto> get copyWith => _$DisciplineDtoCopyWithImpl<DisciplineDto>(this as DisciplineDto, _$identity);

  /// Serializes this DisciplineDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisciplineDto&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,count,colorHex);

@override
String toString() {
  return 'DisciplineDto(name: $name, count: $count, colorHex: $colorHex)';
}


}

/// @nodoc
abstract mixin class $DisciplineDtoCopyWith<$Res>  {
  factory $DisciplineDtoCopyWith(DisciplineDto value, $Res Function(DisciplineDto) _then) = _$DisciplineDtoCopyWithImpl;
@useResult
$Res call({
 String name, int count, String colorHex
});




}
/// @nodoc
class _$DisciplineDtoCopyWithImpl<$Res>
    implements $DisciplineDtoCopyWith<$Res> {
  _$DisciplineDtoCopyWithImpl(this._self, this._then);

  final DisciplineDto _self;
  final $Res Function(DisciplineDto) _then;

/// Create a copy of DisciplineDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? count = null,Object? colorHex = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DisciplineDto].
extension DisciplineDtoPatterns on DisciplineDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisciplineDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisciplineDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisciplineDto value)  $default,){
final _that = this;
switch (_that) {
case _DisciplineDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisciplineDto value)?  $default,){
final _that = this;
switch (_that) {
case _DisciplineDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int count,  String colorHex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisciplineDto() when $default != null:
return $default(_that.name,_that.count,_that.colorHex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int count,  String colorHex)  $default,) {final _that = this;
switch (_that) {
case _DisciplineDto():
return $default(_that.name,_that.count,_that.colorHex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int count,  String colorHex)?  $default,) {final _that = this;
switch (_that) {
case _DisciplineDto() when $default != null:
return $default(_that.name,_that.count,_that.colorHex);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DisciplineDto extends DisciplineDto {
  const _DisciplineDto({required this.name, required this.count, required this.colorHex}): super._();
  factory _DisciplineDto.fromJson(Map<String, dynamic> json) => _$DisciplineDtoFromJson(json);

@override final  String name;
@override final  int count;
@override final  String colorHex;

/// Create a copy of DisciplineDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisciplineDtoCopyWith<_DisciplineDto> get copyWith => __$DisciplineDtoCopyWithImpl<_DisciplineDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DisciplineDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisciplineDto&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,count,colorHex);

@override
String toString() {
  return 'DisciplineDto(name: $name, count: $count, colorHex: $colorHex)';
}


}

/// @nodoc
abstract mixin class _$DisciplineDtoCopyWith<$Res> implements $DisciplineDtoCopyWith<$Res> {
  factory _$DisciplineDtoCopyWith(_DisciplineDto value, $Res Function(_DisciplineDto) _then) = __$DisciplineDtoCopyWithImpl;
@override @useResult
$Res call({
 String name, int count, String colorHex
});




}
/// @nodoc
class __$DisciplineDtoCopyWithImpl<$Res>
    implements _$DisciplineDtoCopyWith<$Res> {
  __$DisciplineDtoCopyWithImpl(this._self, this._then);

  final _DisciplineDto _self;
  final $Res Function(_DisciplineDto) _then;

/// Create a copy of DisciplineDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? count = null,Object? colorHex = null,}) {
  return _then(_DisciplineDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
