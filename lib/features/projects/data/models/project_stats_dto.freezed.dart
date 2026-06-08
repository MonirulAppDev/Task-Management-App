// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_stats_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectStatsDto {

 double get budgetUsed; double get budgetTotal; String get budgetCurrency; int get progressPercentage; int get tasksCompleted; int get tasksTotal;
/// Create a copy of ProjectStatsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectStatsDtoCopyWith<ProjectStatsDto> get copyWith => _$ProjectStatsDtoCopyWithImpl<ProjectStatsDto>(this as ProjectStatsDto, _$identity);

  /// Serializes this ProjectStatsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectStatsDto&&(identical(other.budgetUsed, budgetUsed) || other.budgetUsed == budgetUsed)&&(identical(other.budgetTotal, budgetTotal) || other.budgetTotal == budgetTotal)&&(identical(other.budgetCurrency, budgetCurrency) || other.budgetCurrency == budgetCurrency)&&(identical(other.progressPercentage, progressPercentage) || other.progressPercentage == progressPercentage)&&(identical(other.tasksCompleted, tasksCompleted) || other.tasksCompleted == tasksCompleted)&&(identical(other.tasksTotal, tasksTotal) || other.tasksTotal == tasksTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,budgetUsed,budgetTotal,budgetCurrency,progressPercentage,tasksCompleted,tasksTotal);

@override
String toString() {
  return 'ProjectStatsDto(budgetUsed: $budgetUsed, budgetTotal: $budgetTotal, budgetCurrency: $budgetCurrency, progressPercentage: $progressPercentage, tasksCompleted: $tasksCompleted, tasksTotal: $tasksTotal)';
}


}

/// @nodoc
abstract mixin class $ProjectStatsDtoCopyWith<$Res>  {
  factory $ProjectStatsDtoCopyWith(ProjectStatsDto value, $Res Function(ProjectStatsDto) _then) = _$ProjectStatsDtoCopyWithImpl;
@useResult
$Res call({
 double budgetUsed, double budgetTotal, String budgetCurrency, int progressPercentage, int tasksCompleted, int tasksTotal
});




}
/// @nodoc
class _$ProjectStatsDtoCopyWithImpl<$Res>
    implements $ProjectStatsDtoCopyWith<$Res> {
  _$ProjectStatsDtoCopyWithImpl(this._self, this._then);

  final ProjectStatsDto _self;
  final $Res Function(ProjectStatsDto) _then;

/// Create a copy of ProjectStatsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? budgetUsed = null,Object? budgetTotal = null,Object? budgetCurrency = null,Object? progressPercentage = null,Object? tasksCompleted = null,Object? tasksTotal = null,}) {
  return _then(_self.copyWith(
budgetUsed: null == budgetUsed ? _self.budgetUsed : budgetUsed // ignore: cast_nullable_to_non_nullable
as double,budgetTotal: null == budgetTotal ? _self.budgetTotal : budgetTotal // ignore: cast_nullable_to_non_nullable
as double,budgetCurrency: null == budgetCurrency ? _self.budgetCurrency : budgetCurrency // ignore: cast_nullable_to_non_nullable
as String,progressPercentage: null == progressPercentage ? _self.progressPercentage : progressPercentage // ignore: cast_nullable_to_non_nullable
as int,tasksCompleted: null == tasksCompleted ? _self.tasksCompleted : tasksCompleted // ignore: cast_nullable_to_non_nullable
as int,tasksTotal: null == tasksTotal ? _self.tasksTotal : tasksTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectStatsDto].
extension ProjectStatsDtoPatterns on ProjectStatsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProjectStatsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProjectStatsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProjectStatsDto value)  $default,){
final _that = this;
switch (_that) {
case _ProjectStatsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProjectStatsDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProjectStatsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double budgetUsed,  double budgetTotal,  String budgetCurrency,  int progressPercentage,  int tasksCompleted,  int tasksTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProjectStatsDto() when $default != null:
return $default(_that.budgetUsed,_that.budgetTotal,_that.budgetCurrency,_that.progressPercentage,_that.tasksCompleted,_that.tasksTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double budgetUsed,  double budgetTotal,  String budgetCurrency,  int progressPercentage,  int tasksCompleted,  int tasksTotal)  $default,) {final _that = this;
switch (_that) {
case _ProjectStatsDto():
return $default(_that.budgetUsed,_that.budgetTotal,_that.budgetCurrency,_that.progressPercentage,_that.tasksCompleted,_that.tasksTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double budgetUsed,  double budgetTotal,  String budgetCurrency,  int progressPercentage,  int tasksCompleted,  int tasksTotal)?  $default,) {final _that = this;
switch (_that) {
case _ProjectStatsDto() when $default != null:
return $default(_that.budgetUsed,_that.budgetTotal,_that.budgetCurrency,_that.progressPercentage,_that.tasksCompleted,_that.tasksTotal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProjectStatsDto extends ProjectStatsDto {
  const _ProjectStatsDto({required this.budgetUsed, required this.budgetTotal, required this.budgetCurrency, required this.progressPercentage, required this.tasksCompleted, required this.tasksTotal}): super._();
  factory _ProjectStatsDto.fromJson(Map<String, dynamic> json) => _$ProjectStatsDtoFromJson(json);

@override final  double budgetUsed;
@override final  double budgetTotal;
@override final  String budgetCurrency;
@override final  int progressPercentage;
@override final  int tasksCompleted;
@override final  int tasksTotal;

/// Create a copy of ProjectStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProjectStatsDtoCopyWith<_ProjectStatsDto> get copyWith => __$ProjectStatsDtoCopyWithImpl<_ProjectStatsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProjectStatsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProjectStatsDto&&(identical(other.budgetUsed, budgetUsed) || other.budgetUsed == budgetUsed)&&(identical(other.budgetTotal, budgetTotal) || other.budgetTotal == budgetTotal)&&(identical(other.budgetCurrency, budgetCurrency) || other.budgetCurrency == budgetCurrency)&&(identical(other.progressPercentage, progressPercentage) || other.progressPercentage == progressPercentage)&&(identical(other.tasksCompleted, tasksCompleted) || other.tasksCompleted == tasksCompleted)&&(identical(other.tasksTotal, tasksTotal) || other.tasksTotal == tasksTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,budgetUsed,budgetTotal,budgetCurrency,progressPercentage,tasksCompleted,tasksTotal);

@override
String toString() {
  return 'ProjectStatsDto(budgetUsed: $budgetUsed, budgetTotal: $budgetTotal, budgetCurrency: $budgetCurrency, progressPercentage: $progressPercentage, tasksCompleted: $tasksCompleted, tasksTotal: $tasksTotal)';
}


}

/// @nodoc
abstract mixin class _$ProjectStatsDtoCopyWith<$Res> implements $ProjectStatsDtoCopyWith<$Res> {
  factory _$ProjectStatsDtoCopyWith(_ProjectStatsDto value, $Res Function(_ProjectStatsDto) _then) = __$ProjectStatsDtoCopyWithImpl;
@override @useResult
$Res call({
 double budgetUsed, double budgetTotal, String budgetCurrency, int progressPercentage, int tasksCompleted, int tasksTotal
});




}
/// @nodoc
class __$ProjectStatsDtoCopyWithImpl<$Res>
    implements _$ProjectStatsDtoCopyWith<$Res> {
  __$ProjectStatsDtoCopyWithImpl(this._self, this._then);

  final _ProjectStatsDto _self;
  final $Res Function(_ProjectStatsDto) _then;

/// Create a copy of ProjectStatsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? budgetUsed = null,Object? budgetTotal = null,Object? budgetCurrency = null,Object? progressPercentage = null,Object? tasksCompleted = null,Object? tasksTotal = null,}) {
  return _then(_ProjectStatsDto(
budgetUsed: null == budgetUsed ? _self.budgetUsed : budgetUsed // ignore: cast_nullable_to_non_nullable
as double,budgetTotal: null == budgetTotal ? _self.budgetTotal : budgetTotal // ignore: cast_nullable_to_non_nullable
as double,budgetCurrency: null == budgetCurrency ? _self.budgetCurrency : budgetCurrency // ignore: cast_nullable_to_non_nullable
as String,progressPercentage: null == progressPercentage ? _self.progressPercentage : progressPercentage // ignore: cast_nullable_to_non_nullable
as int,tasksCompleted: null == tasksCompleted ? _self.tasksCompleted : tasksCompleted // ignore: cast_nullable_to_non_nullable
as int,tasksTotal: null == tasksTotal ? _self.tasksTotal : tasksTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
