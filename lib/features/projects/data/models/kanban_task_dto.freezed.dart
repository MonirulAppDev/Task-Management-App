// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kanban_task_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KanbanTaskDto {

 String get id; String get title; String get subtitle; List<KanbanTagDto> get tags; String get priority; String get date; String get assigneeInitials; String get assigneeColor; String get status;
/// Create a copy of KanbanTaskDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KanbanTaskDtoCopyWith<KanbanTaskDto> get copyWith => _$KanbanTaskDtoCopyWithImpl<KanbanTaskDto>(this as KanbanTaskDto, _$identity);

  /// Serializes this KanbanTaskDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KanbanTaskDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.date, date) || other.date == date)&&(identical(other.assigneeInitials, assigneeInitials) || other.assigneeInitials == assigneeInitials)&&(identical(other.assigneeColor, assigneeColor) || other.assigneeColor == assigneeColor)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,subtitle,const DeepCollectionEquality().hash(tags),priority,date,assigneeInitials,assigneeColor,status);

@override
String toString() {
  return 'KanbanTaskDto(id: $id, title: $title, subtitle: $subtitle, tags: $tags, priority: $priority, date: $date, assigneeInitials: $assigneeInitials, assigneeColor: $assigneeColor, status: $status)';
}


}

/// @nodoc
abstract mixin class $KanbanTaskDtoCopyWith<$Res>  {
  factory $KanbanTaskDtoCopyWith(KanbanTaskDto value, $Res Function(KanbanTaskDto) _then) = _$KanbanTaskDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String subtitle, List<KanbanTagDto> tags, String priority, String date, String assigneeInitials, String assigneeColor, String status
});




}
/// @nodoc
class _$KanbanTaskDtoCopyWithImpl<$Res>
    implements $KanbanTaskDtoCopyWith<$Res> {
  _$KanbanTaskDtoCopyWithImpl(this._self, this._then);

  final KanbanTaskDto _self;
  final $Res Function(KanbanTaskDto) _then;

/// Create a copy of KanbanTaskDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? subtitle = null,Object? tags = null,Object? priority = null,Object? date = null,Object? assigneeInitials = null,Object? assigneeColor = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<KanbanTagDto>,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,assigneeInitials: null == assigneeInitials ? _self.assigneeInitials : assigneeInitials // ignore: cast_nullable_to_non_nullable
as String,assigneeColor: null == assigneeColor ? _self.assigneeColor : assigneeColor // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [KanbanTaskDto].
extension KanbanTaskDtoPatterns on KanbanTaskDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KanbanTaskDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KanbanTaskDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KanbanTaskDto value)  $default,){
final _that = this;
switch (_that) {
case _KanbanTaskDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KanbanTaskDto value)?  $default,){
final _that = this;
switch (_that) {
case _KanbanTaskDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String subtitle,  List<KanbanTagDto> tags,  String priority,  String date,  String assigneeInitials,  String assigneeColor,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KanbanTaskDto() when $default != null:
return $default(_that.id,_that.title,_that.subtitle,_that.tags,_that.priority,_that.date,_that.assigneeInitials,_that.assigneeColor,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String subtitle,  List<KanbanTagDto> tags,  String priority,  String date,  String assigneeInitials,  String assigneeColor,  String status)  $default,) {final _that = this;
switch (_that) {
case _KanbanTaskDto():
return $default(_that.id,_that.title,_that.subtitle,_that.tags,_that.priority,_that.date,_that.assigneeInitials,_that.assigneeColor,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String subtitle,  List<KanbanTagDto> tags,  String priority,  String date,  String assigneeInitials,  String assigneeColor,  String status)?  $default,) {final _that = this;
switch (_that) {
case _KanbanTaskDto() when $default != null:
return $default(_that.id,_that.title,_that.subtitle,_that.tags,_that.priority,_that.date,_that.assigneeInitials,_that.assigneeColor,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KanbanTaskDto extends KanbanTaskDto {
  const _KanbanTaskDto({required this.id, required this.title, required this.subtitle, required final  List<KanbanTagDto> tags, required this.priority, required this.date, required this.assigneeInitials, required this.assigneeColor, required this.status}): _tags = tags,super._();
  factory _KanbanTaskDto.fromJson(Map<String, dynamic> json) => _$KanbanTaskDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String subtitle;
 final  List<KanbanTagDto> _tags;
@override List<KanbanTagDto> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  String priority;
@override final  String date;
@override final  String assigneeInitials;
@override final  String assigneeColor;
@override final  String status;

/// Create a copy of KanbanTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KanbanTaskDtoCopyWith<_KanbanTaskDto> get copyWith => __$KanbanTaskDtoCopyWithImpl<_KanbanTaskDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KanbanTaskDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KanbanTaskDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.date, date) || other.date == date)&&(identical(other.assigneeInitials, assigneeInitials) || other.assigneeInitials == assigneeInitials)&&(identical(other.assigneeColor, assigneeColor) || other.assigneeColor == assigneeColor)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,subtitle,const DeepCollectionEquality().hash(_tags),priority,date,assigneeInitials,assigneeColor,status);

@override
String toString() {
  return 'KanbanTaskDto(id: $id, title: $title, subtitle: $subtitle, tags: $tags, priority: $priority, date: $date, assigneeInitials: $assigneeInitials, assigneeColor: $assigneeColor, status: $status)';
}


}

/// @nodoc
abstract mixin class _$KanbanTaskDtoCopyWith<$Res> implements $KanbanTaskDtoCopyWith<$Res> {
  factory _$KanbanTaskDtoCopyWith(_KanbanTaskDto value, $Res Function(_KanbanTaskDto) _then) = __$KanbanTaskDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String subtitle, List<KanbanTagDto> tags, String priority, String date, String assigneeInitials, String assigneeColor, String status
});




}
/// @nodoc
class __$KanbanTaskDtoCopyWithImpl<$Res>
    implements _$KanbanTaskDtoCopyWith<$Res> {
  __$KanbanTaskDtoCopyWithImpl(this._self, this._then);

  final _KanbanTaskDto _self;
  final $Res Function(_KanbanTaskDto) _then;

/// Create a copy of KanbanTaskDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? subtitle = null,Object? tags = null,Object? priority = null,Object? date = null,Object? assigneeInitials = null,Object? assigneeColor = null,Object? status = null,}) {
  return _then(_KanbanTaskDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<KanbanTagDto>,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,assigneeInitials: null == assigneeInitials ? _self.assigneeInitials : assigneeInitials // ignore: cast_nullable_to_non_nullable
as String,assigneeColor: null == assigneeColor ? _self.assigneeColor : assigneeColor // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
