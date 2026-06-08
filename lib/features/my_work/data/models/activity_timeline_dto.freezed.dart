// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_timeline_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivityTimelineDto {

 String get icon; String get iconColor; String get iconBgColor; String get title; String get subtitle;
/// Create a copy of ActivityTimelineDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityTimelineDtoCopyWith<ActivityTimelineDto> get copyWith => _$ActivityTimelineDtoCopyWithImpl<ActivityTimelineDto>(this as ActivityTimelineDto, _$identity);

  /// Serializes this ActivityTimelineDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityTimelineDto&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.iconColor, iconColor) || other.iconColor == iconColor)&&(identical(other.iconBgColor, iconBgColor) || other.iconBgColor == iconBgColor)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,icon,iconColor,iconBgColor,title,subtitle);

@override
String toString() {
  return 'ActivityTimelineDto(icon: $icon, iconColor: $iconColor, iconBgColor: $iconBgColor, title: $title, subtitle: $subtitle)';
}


}

/// @nodoc
abstract mixin class $ActivityTimelineDtoCopyWith<$Res>  {
  factory $ActivityTimelineDtoCopyWith(ActivityTimelineDto value, $Res Function(ActivityTimelineDto) _then) = _$ActivityTimelineDtoCopyWithImpl;
@useResult
$Res call({
 String icon, String iconColor, String iconBgColor, String title, String subtitle
});




}
/// @nodoc
class _$ActivityTimelineDtoCopyWithImpl<$Res>
    implements $ActivityTimelineDtoCopyWith<$Res> {
  _$ActivityTimelineDtoCopyWithImpl(this._self, this._then);

  final ActivityTimelineDto _self;
  final $Res Function(ActivityTimelineDto) _then;

/// Create a copy of ActivityTimelineDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? icon = null,Object? iconColor = null,Object? iconBgColor = null,Object? title = null,Object? subtitle = null,}) {
  return _then(_self.copyWith(
icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,iconColor: null == iconColor ? _self.iconColor : iconColor // ignore: cast_nullable_to_non_nullable
as String,iconBgColor: null == iconBgColor ? _self.iconBgColor : iconBgColor // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ActivityTimelineDto].
extension ActivityTimelineDtoPatterns on ActivityTimelineDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActivityTimelineDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActivityTimelineDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActivityTimelineDto value)  $default,){
final _that = this;
switch (_that) {
case _ActivityTimelineDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActivityTimelineDto value)?  $default,){
final _that = this;
switch (_that) {
case _ActivityTimelineDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String icon,  String iconColor,  String iconBgColor,  String title,  String subtitle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActivityTimelineDto() when $default != null:
return $default(_that.icon,_that.iconColor,_that.iconBgColor,_that.title,_that.subtitle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String icon,  String iconColor,  String iconBgColor,  String title,  String subtitle)  $default,) {final _that = this;
switch (_that) {
case _ActivityTimelineDto():
return $default(_that.icon,_that.iconColor,_that.iconBgColor,_that.title,_that.subtitle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String icon,  String iconColor,  String iconBgColor,  String title,  String subtitle)?  $default,) {final _that = this;
switch (_that) {
case _ActivityTimelineDto() when $default != null:
return $default(_that.icon,_that.iconColor,_that.iconBgColor,_that.title,_that.subtitle);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActivityTimelineDto extends ActivityTimelineDto {
  const _ActivityTimelineDto({required this.icon, required this.iconColor, required this.iconBgColor, required this.title, required this.subtitle}): super._();
  factory _ActivityTimelineDto.fromJson(Map<String, dynamic> json) => _$ActivityTimelineDtoFromJson(json);

@override final  String icon;
@override final  String iconColor;
@override final  String iconBgColor;
@override final  String title;
@override final  String subtitle;

/// Create a copy of ActivityTimelineDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivityTimelineDtoCopyWith<_ActivityTimelineDto> get copyWith => __$ActivityTimelineDtoCopyWithImpl<_ActivityTimelineDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActivityTimelineDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActivityTimelineDto&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.iconColor, iconColor) || other.iconColor == iconColor)&&(identical(other.iconBgColor, iconBgColor) || other.iconBgColor == iconBgColor)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,icon,iconColor,iconBgColor,title,subtitle);

@override
String toString() {
  return 'ActivityTimelineDto(icon: $icon, iconColor: $iconColor, iconBgColor: $iconBgColor, title: $title, subtitle: $subtitle)';
}


}

/// @nodoc
abstract mixin class _$ActivityTimelineDtoCopyWith<$Res> implements $ActivityTimelineDtoCopyWith<$Res> {
  factory _$ActivityTimelineDtoCopyWith(_ActivityTimelineDto value, $Res Function(_ActivityTimelineDto) _then) = __$ActivityTimelineDtoCopyWithImpl;
@override @useResult
$Res call({
 String icon, String iconColor, String iconBgColor, String title, String subtitle
});




}
/// @nodoc
class __$ActivityTimelineDtoCopyWithImpl<$Res>
    implements _$ActivityTimelineDtoCopyWith<$Res> {
  __$ActivityTimelineDtoCopyWithImpl(this._self, this._then);

  final _ActivityTimelineDto _self;
  final $Res Function(_ActivityTimelineDto) _then;

/// Create a copy of ActivityTimelineDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? icon = null,Object? iconColor = null,Object? iconBgColor = null,Object? title = null,Object? subtitle = null,}) {
  return _then(_ActivityTimelineDto(
icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,iconColor: null == iconColor ? _self.iconColor : iconColor // ignore: cast_nullable_to_non_nullable
as String,iconBgColor: null == iconBgColor ? _self.iconBgColor : iconBgColor // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
