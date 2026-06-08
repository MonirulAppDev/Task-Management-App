// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_summary_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileSummaryDto {

 String get name; String get role; String get email; double get completionPercentage;
/// Create a copy of ProfileSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileSummaryDtoCopyWith<ProfileSummaryDto> get copyWith => _$ProfileSummaryDtoCopyWithImpl<ProfileSummaryDto>(this as ProfileSummaryDto, _$identity);

  /// Serializes this ProfileSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileSummaryDto&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.email, email) || other.email == email)&&(identical(other.completionPercentage, completionPercentage) || other.completionPercentage == completionPercentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,role,email,completionPercentage);

@override
String toString() {
  return 'ProfileSummaryDto(name: $name, role: $role, email: $email, completionPercentage: $completionPercentage)';
}


}

/// @nodoc
abstract mixin class $ProfileSummaryDtoCopyWith<$Res>  {
  factory $ProfileSummaryDtoCopyWith(ProfileSummaryDto value, $Res Function(ProfileSummaryDto) _then) = _$ProfileSummaryDtoCopyWithImpl;
@useResult
$Res call({
 String name, String role, String email, double completionPercentage
});




}
/// @nodoc
class _$ProfileSummaryDtoCopyWithImpl<$Res>
    implements $ProfileSummaryDtoCopyWith<$Res> {
  _$ProfileSummaryDtoCopyWithImpl(this._self, this._then);

  final ProfileSummaryDto _self;
  final $Res Function(ProfileSummaryDto) _then;

/// Create a copy of ProfileSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? role = null,Object? email = null,Object? completionPercentage = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,completionPercentage: null == completionPercentage ? _self.completionPercentage : completionPercentage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileSummaryDto].
extension ProfileSummaryDtoPatterns on ProfileSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _ProfileSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String role,  String email,  double completionPercentage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileSummaryDto() when $default != null:
return $default(_that.name,_that.role,_that.email,_that.completionPercentage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String role,  String email,  double completionPercentage)  $default,) {final _that = this;
switch (_that) {
case _ProfileSummaryDto():
return $default(_that.name,_that.role,_that.email,_that.completionPercentage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String role,  String email,  double completionPercentage)?  $default,) {final _that = this;
switch (_that) {
case _ProfileSummaryDto() when $default != null:
return $default(_that.name,_that.role,_that.email,_that.completionPercentage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileSummaryDto extends ProfileSummaryDto {
  const _ProfileSummaryDto({required this.name, required this.role, required this.email, required this.completionPercentage}): super._();
  factory _ProfileSummaryDto.fromJson(Map<String, dynamic> json) => _$ProfileSummaryDtoFromJson(json);

@override final  String name;
@override final  String role;
@override final  String email;
@override final  double completionPercentage;

/// Create a copy of ProfileSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileSummaryDtoCopyWith<_ProfileSummaryDto> get copyWith => __$ProfileSummaryDtoCopyWithImpl<_ProfileSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileSummaryDto&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.email, email) || other.email == email)&&(identical(other.completionPercentage, completionPercentage) || other.completionPercentage == completionPercentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,role,email,completionPercentage);

@override
String toString() {
  return 'ProfileSummaryDto(name: $name, role: $role, email: $email, completionPercentage: $completionPercentage)';
}


}

/// @nodoc
abstract mixin class _$ProfileSummaryDtoCopyWith<$Res> implements $ProfileSummaryDtoCopyWith<$Res> {
  factory _$ProfileSummaryDtoCopyWith(_ProfileSummaryDto value, $Res Function(_ProfileSummaryDto) _then) = __$ProfileSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
 String name, String role, String email, double completionPercentage
});




}
/// @nodoc
class __$ProfileSummaryDtoCopyWithImpl<$Res>
    implements _$ProfileSummaryDtoCopyWith<$Res> {
  __$ProfileSummaryDtoCopyWithImpl(this._self, this._then);

  final _ProfileSummaryDto _self;
  final $Res Function(_ProfileSummaryDto) _then;

/// Create a copy of ProfileSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? role = null,Object? email = null,Object? completionPercentage = null,}) {
  return _then(_ProfileSummaryDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,completionPercentage: null == completionPercentage ? _self.completionPercentage : completionPercentage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
