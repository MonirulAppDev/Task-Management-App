// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_avatar_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeamAvatarDto {

 String get initials; String get color; String? get textColor;
/// Create a copy of TeamAvatarDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamAvatarDtoCopyWith<TeamAvatarDto> get copyWith => _$TeamAvatarDtoCopyWithImpl<TeamAvatarDto>(this as TeamAvatarDto, _$identity);

  /// Serializes this TeamAvatarDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamAvatarDto&&(identical(other.initials, initials) || other.initials == initials)&&(identical(other.color, color) || other.color == color)&&(identical(other.textColor, textColor) || other.textColor == textColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,initials,color,textColor);

@override
String toString() {
  return 'TeamAvatarDto(initials: $initials, color: $color, textColor: $textColor)';
}


}

/// @nodoc
abstract mixin class $TeamAvatarDtoCopyWith<$Res>  {
  factory $TeamAvatarDtoCopyWith(TeamAvatarDto value, $Res Function(TeamAvatarDto) _then) = _$TeamAvatarDtoCopyWithImpl;
@useResult
$Res call({
 String initials, String color, String? textColor
});




}
/// @nodoc
class _$TeamAvatarDtoCopyWithImpl<$Res>
    implements $TeamAvatarDtoCopyWith<$Res> {
  _$TeamAvatarDtoCopyWithImpl(this._self, this._then);

  final TeamAvatarDto _self;
  final $Res Function(TeamAvatarDto) _then;

/// Create a copy of TeamAvatarDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? initials = null,Object? color = null,Object? textColor = freezed,}) {
  return _then(_self.copyWith(
initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,textColor: freezed == textColor ? _self.textColor : textColor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TeamAvatarDto].
extension TeamAvatarDtoPatterns on TeamAvatarDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamAvatarDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamAvatarDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamAvatarDto value)  $default,){
final _that = this;
switch (_that) {
case _TeamAvatarDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamAvatarDto value)?  $default,){
final _that = this;
switch (_that) {
case _TeamAvatarDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String initials,  String color,  String? textColor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamAvatarDto() when $default != null:
return $default(_that.initials,_that.color,_that.textColor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String initials,  String color,  String? textColor)  $default,) {final _that = this;
switch (_that) {
case _TeamAvatarDto():
return $default(_that.initials,_that.color,_that.textColor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String initials,  String color,  String? textColor)?  $default,) {final _that = this;
switch (_that) {
case _TeamAvatarDto() when $default != null:
return $default(_that.initials,_that.color,_that.textColor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeamAvatarDto extends TeamAvatarDto {
  const _TeamAvatarDto({required this.initials, required this.color, this.textColor}): super._();
  factory _TeamAvatarDto.fromJson(Map<String, dynamic> json) => _$TeamAvatarDtoFromJson(json);

@override final  String initials;
@override final  String color;
@override final  String? textColor;

/// Create a copy of TeamAvatarDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamAvatarDtoCopyWith<_TeamAvatarDto> get copyWith => __$TeamAvatarDtoCopyWithImpl<_TeamAvatarDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamAvatarDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamAvatarDto&&(identical(other.initials, initials) || other.initials == initials)&&(identical(other.color, color) || other.color == color)&&(identical(other.textColor, textColor) || other.textColor == textColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,initials,color,textColor);

@override
String toString() {
  return 'TeamAvatarDto(initials: $initials, color: $color, textColor: $textColor)';
}


}

/// @nodoc
abstract mixin class _$TeamAvatarDtoCopyWith<$Res> implements $TeamAvatarDtoCopyWith<$Res> {
  factory _$TeamAvatarDtoCopyWith(_TeamAvatarDto value, $Res Function(_TeamAvatarDto) _then) = __$TeamAvatarDtoCopyWithImpl;
@override @useResult
$Res call({
 String initials, String color, String? textColor
});




}
/// @nodoc
class __$TeamAvatarDtoCopyWithImpl<$Res>
    implements _$TeamAvatarDtoCopyWith<$Res> {
  __$TeamAvatarDtoCopyWithImpl(this._self, this._then);

  final _TeamAvatarDto _self;
  final $Res Function(_TeamAvatarDto) _then;

/// Create a copy of TeamAvatarDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? initials = null,Object? color = null,Object? textColor = freezed,}) {
  return _then(_TeamAvatarDto(
initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,textColor: freezed == textColor ? _self.textColor : textColor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
