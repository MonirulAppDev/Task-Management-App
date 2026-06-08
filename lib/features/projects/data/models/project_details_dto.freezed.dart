// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_details_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectDetailsDto {

 String get id; String get title; String get description; List<TeamAvatarDto> get teamAvatars; ProjectPhaseDto get phase; List<String> get tags; ProjectStatsDto get stats; List<KanbanTaskDto> get tasks;
/// Create a copy of ProjectDetailsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectDetailsDtoCopyWith<ProjectDetailsDto> get copyWith => _$ProjectDetailsDtoCopyWithImpl<ProjectDetailsDto>(this as ProjectDetailsDto, _$identity);

  /// Serializes this ProjectDetailsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectDetailsDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.teamAvatars, teamAvatars)&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.stats, stats) || other.stats == stats)&&const DeepCollectionEquality().equals(other.tasks, tasks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,const DeepCollectionEquality().hash(teamAvatars),phase,const DeepCollectionEquality().hash(tags),stats,const DeepCollectionEquality().hash(tasks));

@override
String toString() {
  return 'ProjectDetailsDto(id: $id, title: $title, description: $description, teamAvatars: $teamAvatars, phase: $phase, tags: $tags, stats: $stats, tasks: $tasks)';
}


}

/// @nodoc
abstract mixin class $ProjectDetailsDtoCopyWith<$Res>  {
  factory $ProjectDetailsDtoCopyWith(ProjectDetailsDto value, $Res Function(ProjectDetailsDto) _then) = _$ProjectDetailsDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String description, List<TeamAvatarDto> teamAvatars, ProjectPhaseDto phase, List<String> tags, ProjectStatsDto stats, List<KanbanTaskDto> tasks
});


$ProjectPhaseDtoCopyWith<$Res> get phase;$ProjectStatsDtoCopyWith<$Res> get stats;

}
/// @nodoc
class _$ProjectDetailsDtoCopyWithImpl<$Res>
    implements $ProjectDetailsDtoCopyWith<$Res> {
  _$ProjectDetailsDtoCopyWithImpl(this._self, this._then);

  final ProjectDetailsDto _self;
  final $Res Function(ProjectDetailsDto) _then;

/// Create a copy of ProjectDetailsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? teamAvatars = null,Object? phase = null,Object? tags = null,Object? stats = null,Object? tasks = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,teamAvatars: null == teamAvatars ? _self.teamAvatars : teamAvatars // ignore: cast_nullable_to_non_nullable
as List<TeamAvatarDto>,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ProjectPhaseDto,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as ProjectStatsDto,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<KanbanTaskDto>,
  ));
}
/// Create a copy of ProjectDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectPhaseDtoCopyWith<$Res> get phase {
  
  return $ProjectPhaseDtoCopyWith<$Res>(_self.phase, (value) {
    return _then(_self.copyWith(phase: value));
  });
}/// Create a copy of ProjectDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectStatsDtoCopyWith<$Res> get stats {
  
  return $ProjectStatsDtoCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProjectDetailsDto].
extension ProjectDetailsDtoPatterns on ProjectDetailsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProjectDetailsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProjectDetailsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProjectDetailsDto value)  $default,){
final _that = this;
switch (_that) {
case _ProjectDetailsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProjectDetailsDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProjectDetailsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String description,  List<TeamAvatarDto> teamAvatars,  ProjectPhaseDto phase,  List<String> tags,  ProjectStatsDto stats,  List<KanbanTaskDto> tasks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProjectDetailsDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.teamAvatars,_that.phase,_that.tags,_that.stats,_that.tasks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String description,  List<TeamAvatarDto> teamAvatars,  ProjectPhaseDto phase,  List<String> tags,  ProjectStatsDto stats,  List<KanbanTaskDto> tasks)  $default,) {final _that = this;
switch (_that) {
case _ProjectDetailsDto():
return $default(_that.id,_that.title,_that.description,_that.teamAvatars,_that.phase,_that.tags,_that.stats,_that.tasks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String description,  List<TeamAvatarDto> teamAvatars,  ProjectPhaseDto phase,  List<String> tags,  ProjectStatsDto stats,  List<KanbanTaskDto> tasks)?  $default,) {final _that = this;
switch (_that) {
case _ProjectDetailsDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.teamAvatars,_that.phase,_that.tags,_that.stats,_that.tasks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProjectDetailsDto extends ProjectDetailsDto {
  const _ProjectDetailsDto({required this.id, required this.title, required this.description, required final  List<TeamAvatarDto> teamAvatars, required this.phase, required final  List<String> tags, required this.stats, required final  List<KanbanTaskDto> tasks}): _teamAvatars = teamAvatars,_tags = tags,_tasks = tasks,super._();
  factory _ProjectDetailsDto.fromJson(Map<String, dynamic> json) => _$ProjectDetailsDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String description;
 final  List<TeamAvatarDto> _teamAvatars;
@override List<TeamAvatarDto> get teamAvatars {
  if (_teamAvatars is EqualUnmodifiableListView) return _teamAvatars;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_teamAvatars);
}

@override final  ProjectPhaseDto phase;
 final  List<String> _tags;
@override List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  ProjectStatsDto stats;
 final  List<KanbanTaskDto> _tasks;
@override List<KanbanTaskDto> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}


/// Create a copy of ProjectDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProjectDetailsDtoCopyWith<_ProjectDetailsDto> get copyWith => __$ProjectDetailsDtoCopyWithImpl<_ProjectDetailsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProjectDetailsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProjectDetailsDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._teamAvatars, _teamAvatars)&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.stats, stats) || other.stats == stats)&&const DeepCollectionEquality().equals(other._tasks, _tasks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,const DeepCollectionEquality().hash(_teamAvatars),phase,const DeepCollectionEquality().hash(_tags),stats,const DeepCollectionEquality().hash(_tasks));

@override
String toString() {
  return 'ProjectDetailsDto(id: $id, title: $title, description: $description, teamAvatars: $teamAvatars, phase: $phase, tags: $tags, stats: $stats, tasks: $tasks)';
}


}

/// @nodoc
abstract mixin class _$ProjectDetailsDtoCopyWith<$Res> implements $ProjectDetailsDtoCopyWith<$Res> {
  factory _$ProjectDetailsDtoCopyWith(_ProjectDetailsDto value, $Res Function(_ProjectDetailsDto) _then) = __$ProjectDetailsDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String description, List<TeamAvatarDto> teamAvatars, ProjectPhaseDto phase, List<String> tags, ProjectStatsDto stats, List<KanbanTaskDto> tasks
});


@override $ProjectPhaseDtoCopyWith<$Res> get phase;@override $ProjectStatsDtoCopyWith<$Res> get stats;

}
/// @nodoc
class __$ProjectDetailsDtoCopyWithImpl<$Res>
    implements _$ProjectDetailsDtoCopyWith<$Res> {
  __$ProjectDetailsDtoCopyWithImpl(this._self, this._then);

  final _ProjectDetailsDto _self;
  final $Res Function(_ProjectDetailsDto) _then;

/// Create a copy of ProjectDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? teamAvatars = null,Object? phase = null,Object? tags = null,Object? stats = null,Object? tasks = null,}) {
  return _then(_ProjectDetailsDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,teamAvatars: null == teamAvatars ? _self._teamAvatars : teamAvatars // ignore: cast_nullable_to_non_nullable
as List<TeamAvatarDto>,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ProjectPhaseDto,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as ProjectStatsDto,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<KanbanTaskDto>,
  ));
}

/// Create a copy of ProjectDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectPhaseDtoCopyWith<$Res> get phase {
  
  return $ProjectPhaseDtoCopyWith<$Res>(_self.phase, (value) {
    return _then(_self.copyWith(phase: value));
  });
}/// Create a copy of ProjectDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProjectStatsDtoCopyWith<$Res> get stats {
  
  return $ProjectStatsDtoCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}

// dart format on
