// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_stat_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardStatItemDto {

 int get count; String get subtitle;
/// Create a copy of DashboardStatItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardStatItemDtoCopyWith<DashboardStatItemDto> get copyWith => _$DashboardStatItemDtoCopyWithImpl<DashboardStatItemDto>(this as DashboardStatItemDto, _$identity);

  /// Serializes this DashboardStatItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardStatItemDto&&(identical(other.count, count) || other.count == count)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,count,subtitle);

@override
String toString() {
  return 'DashboardStatItemDto(count: $count, subtitle: $subtitle)';
}


}

/// @nodoc
abstract mixin class $DashboardStatItemDtoCopyWith<$Res>  {
  factory $DashboardStatItemDtoCopyWith(DashboardStatItemDto value, $Res Function(DashboardStatItemDto) _then) = _$DashboardStatItemDtoCopyWithImpl;
@useResult
$Res call({
 int count, String subtitle
});




}
/// @nodoc
class _$DashboardStatItemDtoCopyWithImpl<$Res>
    implements $DashboardStatItemDtoCopyWith<$Res> {
  _$DashboardStatItemDtoCopyWithImpl(this._self, this._then);

  final DashboardStatItemDto _self;
  final $Res Function(DashboardStatItemDto) _then;

/// Create a copy of DashboardStatItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? subtitle = null,}) {
  return _then(_self.copyWith(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardStatItemDto].
extension DashboardStatItemDtoPatterns on DashboardStatItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardStatItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardStatItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardStatItemDto value)  $default,){
final _that = this;
switch (_that) {
case _DashboardStatItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardStatItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardStatItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  String subtitle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardStatItemDto() when $default != null:
return $default(_that.count,_that.subtitle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  String subtitle)  $default,) {final _that = this;
switch (_that) {
case _DashboardStatItemDto():
return $default(_that.count,_that.subtitle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  String subtitle)?  $default,) {final _that = this;
switch (_that) {
case _DashboardStatItemDto() when $default != null:
return $default(_that.count,_that.subtitle);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardStatItemDto extends DashboardStatItemDto {
  const _DashboardStatItemDto({required this.count, required this.subtitle}): super._();
  factory _DashboardStatItemDto.fromJson(Map<String, dynamic> json) => _$DashboardStatItemDtoFromJson(json);

@override final  int count;
@override final  String subtitle;

/// Create a copy of DashboardStatItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardStatItemDtoCopyWith<_DashboardStatItemDto> get copyWith => __$DashboardStatItemDtoCopyWithImpl<_DashboardStatItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardStatItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardStatItemDto&&(identical(other.count, count) || other.count == count)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,count,subtitle);

@override
String toString() {
  return 'DashboardStatItemDto(count: $count, subtitle: $subtitle)';
}


}

/// @nodoc
abstract mixin class _$DashboardStatItemDtoCopyWith<$Res> implements $DashboardStatItemDtoCopyWith<$Res> {
  factory _$DashboardStatItemDtoCopyWith(_DashboardStatItemDto value, $Res Function(_DashboardStatItemDto) _then) = __$DashboardStatItemDtoCopyWithImpl;
@override @useResult
$Res call({
 int count, String subtitle
});




}
/// @nodoc
class __$DashboardStatItemDtoCopyWithImpl<$Res>
    implements _$DashboardStatItemDtoCopyWith<$Res> {
  __$DashboardStatItemDtoCopyWithImpl(this._self, this._then);

  final _DashboardStatItemDto _self;
  final $Res Function(_DashboardStatItemDto) _then;

/// Create a copy of DashboardStatItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? subtitle = null,}) {
  return _then(_DashboardStatItemDto(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
