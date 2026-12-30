// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'practice_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PracticeExercise {

 String get name; int get sets; String get reps; String get rest; String get notes; String? get videoUrl;
/// Create a copy of PracticeExercise
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PracticeExerciseCopyWith<PracticeExercise> get copyWith => _$PracticeExerciseCopyWithImpl<PracticeExercise>(this as PracticeExercise, _$identity);

  /// Serializes this PracticeExercise to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PracticeExercise&&(identical(other.name, name) || other.name == name)&&(identical(other.sets, sets) || other.sets == sets)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.rest, rest) || other.rest == rest)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,sets,reps,rest,notes,videoUrl);

@override
String toString() {
  return 'PracticeExercise(name: $name, sets: $sets, reps: $reps, rest: $rest, notes: $notes, videoUrl: $videoUrl)';
}


}

/// @nodoc
abstract mixin class $PracticeExerciseCopyWith<$Res>  {
  factory $PracticeExerciseCopyWith(PracticeExercise value, $Res Function(PracticeExercise) _then) = _$PracticeExerciseCopyWithImpl;
@useResult
$Res call({
 String name, int sets, String reps, String rest, String notes, String? videoUrl
});




}
/// @nodoc
class _$PracticeExerciseCopyWithImpl<$Res>
    implements $PracticeExerciseCopyWith<$Res> {
  _$PracticeExerciseCopyWithImpl(this._self, this._then);

  final PracticeExercise _self;
  final $Res Function(PracticeExercise) _then;

/// Create a copy of PracticeExercise
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? sets = null,Object? reps = null,Object? rest = null,Object? notes = null,Object? videoUrl = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as String,rest: null == rest ? _self.rest : rest // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PracticeExercise].
extension PracticeExercisePatterns on PracticeExercise {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PracticeExercise value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PracticeExercise() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PracticeExercise value)  $default,){
final _that = this;
switch (_that) {
case _PracticeExercise():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PracticeExercise value)?  $default,){
final _that = this;
switch (_that) {
case _PracticeExercise() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int sets,  String reps,  String rest,  String notes,  String? videoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PracticeExercise() when $default != null:
return $default(_that.name,_that.sets,_that.reps,_that.rest,_that.notes,_that.videoUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int sets,  String reps,  String rest,  String notes,  String? videoUrl)  $default,) {final _that = this;
switch (_that) {
case _PracticeExercise():
return $default(_that.name,_that.sets,_that.reps,_that.rest,_that.notes,_that.videoUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int sets,  String reps,  String rest,  String notes,  String? videoUrl)?  $default,) {final _that = this;
switch (_that) {
case _PracticeExercise() when $default != null:
return $default(_that.name,_that.sets,_that.reps,_that.rest,_that.notes,_that.videoUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PracticeExercise implements PracticeExercise {
  const _PracticeExercise({required this.name, this.sets = 3, this.reps = '10', this.rest = '60s', this.notes = '', this.videoUrl});
  factory _PracticeExercise.fromJson(Map<String, dynamic> json) => _$PracticeExerciseFromJson(json);

@override final  String name;
@override@JsonKey() final  int sets;
@override@JsonKey() final  String reps;
@override@JsonKey() final  String rest;
@override@JsonKey() final  String notes;
@override final  String? videoUrl;

/// Create a copy of PracticeExercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PracticeExerciseCopyWith<_PracticeExercise> get copyWith => __$PracticeExerciseCopyWithImpl<_PracticeExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PracticeExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PracticeExercise&&(identical(other.name, name) || other.name == name)&&(identical(other.sets, sets) || other.sets == sets)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.rest, rest) || other.rest == rest)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,sets,reps,rest,notes,videoUrl);

@override
String toString() {
  return 'PracticeExercise(name: $name, sets: $sets, reps: $reps, rest: $rest, notes: $notes, videoUrl: $videoUrl)';
}


}

/// @nodoc
abstract mixin class _$PracticeExerciseCopyWith<$Res> implements $PracticeExerciseCopyWith<$Res> {
  factory _$PracticeExerciseCopyWith(_PracticeExercise value, $Res Function(_PracticeExercise) _then) = __$PracticeExerciseCopyWithImpl;
@override @useResult
$Res call({
 String name, int sets, String reps, String rest, String notes, String? videoUrl
});




}
/// @nodoc
class __$PracticeExerciseCopyWithImpl<$Res>
    implements _$PracticeExerciseCopyWith<$Res> {
  __$PracticeExerciseCopyWithImpl(this._self, this._then);

  final _PracticeExercise _self;
  final $Res Function(_PracticeExercise) _then;

/// Create a copy of PracticeExercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? sets = null,Object? reps = null,Object? rest = null,Object? notes = null,Object? videoUrl = freezed,}) {
  return _then(_PracticeExercise(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as String,rest: null == rest ? _self.rest : rest // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PracticePlan {

 String get id; String get traineeId; String get traineeName; String get trainerId; String get trainerName; String get title; DateTime get scheduledDate; List<PracticeExercise> get exercises; bool get isDone; DateTime? get doneAt; DateTime? get createdAt;
/// Create a copy of PracticePlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PracticePlanCopyWith<PracticePlan> get copyWith => _$PracticePlanCopyWithImpl<PracticePlan>(this as PracticePlan, _$identity);

  /// Serializes this PracticePlan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PracticePlan&&(identical(other.id, id) || other.id == id)&&(identical(other.traineeId, traineeId) || other.traineeId == traineeId)&&(identical(other.traineeName, traineeName) || other.traineeName == traineeName)&&(identical(other.trainerId, trainerId) || other.trainerId == trainerId)&&(identical(other.trainerName, trainerName) || other.trainerName == trainerName)&&(identical(other.title, title) || other.title == title)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&const DeepCollectionEquality().equals(other.exercises, exercises)&&(identical(other.isDone, isDone) || other.isDone == isDone)&&(identical(other.doneAt, doneAt) || other.doneAt == doneAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,traineeId,traineeName,trainerId,trainerName,title,scheduledDate,const DeepCollectionEquality().hash(exercises),isDone,doneAt,createdAt);

@override
String toString() {
  return 'PracticePlan(id: $id, traineeId: $traineeId, traineeName: $traineeName, trainerId: $trainerId, trainerName: $trainerName, title: $title, scheduledDate: $scheduledDate, exercises: $exercises, isDone: $isDone, doneAt: $doneAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $PracticePlanCopyWith<$Res>  {
  factory $PracticePlanCopyWith(PracticePlan value, $Res Function(PracticePlan) _then) = _$PracticePlanCopyWithImpl;
@useResult
$Res call({
 String id, String traineeId, String traineeName, String trainerId, String trainerName, String title, DateTime scheduledDate, List<PracticeExercise> exercises, bool isDone, DateTime? doneAt, DateTime? createdAt
});




}
/// @nodoc
class _$PracticePlanCopyWithImpl<$Res>
    implements $PracticePlanCopyWith<$Res> {
  _$PracticePlanCopyWithImpl(this._self, this._then);

  final PracticePlan _self;
  final $Res Function(PracticePlan) _then;

/// Create a copy of PracticePlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? traineeId = null,Object? traineeName = null,Object? trainerId = null,Object? trainerName = null,Object? title = null,Object? scheduledDate = null,Object? exercises = null,Object? isDone = null,Object? doneAt = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,traineeId: null == traineeId ? _self.traineeId : traineeId // ignore: cast_nullable_to_non_nullable
as String,traineeName: null == traineeName ? _self.traineeName : traineeName // ignore: cast_nullable_to_non_nullable
as String,trainerId: null == trainerId ? _self.trainerId : trainerId // ignore: cast_nullable_to_non_nullable
as String,trainerName: null == trainerName ? _self.trainerName : trainerName // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: null == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime,exercises: null == exercises ? _self.exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<PracticeExercise>,isDone: null == isDone ? _self.isDone : isDone // ignore: cast_nullable_to_non_nullable
as bool,doneAt: freezed == doneAt ? _self.doneAt : doneAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PracticePlan].
extension PracticePlanPatterns on PracticePlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PracticePlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PracticePlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PracticePlan value)  $default,){
final _that = this;
switch (_that) {
case _PracticePlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PracticePlan value)?  $default,){
final _that = this;
switch (_that) {
case _PracticePlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String traineeId,  String traineeName,  String trainerId,  String trainerName,  String title,  DateTime scheduledDate,  List<PracticeExercise> exercises,  bool isDone,  DateTime? doneAt,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PracticePlan() when $default != null:
return $default(_that.id,_that.traineeId,_that.traineeName,_that.trainerId,_that.trainerName,_that.title,_that.scheduledDate,_that.exercises,_that.isDone,_that.doneAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String traineeId,  String traineeName,  String trainerId,  String trainerName,  String title,  DateTime scheduledDate,  List<PracticeExercise> exercises,  bool isDone,  DateTime? doneAt,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _PracticePlan():
return $default(_that.id,_that.traineeId,_that.traineeName,_that.trainerId,_that.trainerName,_that.title,_that.scheduledDate,_that.exercises,_that.isDone,_that.doneAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String traineeId,  String traineeName,  String trainerId,  String trainerName,  String title,  DateTime scheduledDate,  List<PracticeExercise> exercises,  bool isDone,  DateTime? doneAt,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PracticePlan() when $default != null:
return $default(_that.id,_that.traineeId,_that.traineeName,_that.trainerId,_that.trainerName,_that.title,_that.scheduledDate,_that.exercises,_that.isDone,_that.doneAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PracticePlan implements PracticePlan {
  const _PracticePlan({required this.id, required this.traineeId, required this.traineeName, required this.trainerId, required this.trainerName, required this.title, required this.scheduledDate, required this.exercises, this.isDone = false, this.doneAt, this.createdAt});
  factory _PracticePlan.fromJson(Map<String, dynamic> json) => _$PracticePlanFromJson(json);

@override final  String id;
@override final  String traineeId;
@override final  String traineeName;
@override final  String trainerId;
@override final  String trainerName;
@override final  String title;
@override final  DateTime scheduledDate;
@override final  List<PracticeExercise> exercises;
@override@JsonKey() final  bool isDone;
@override final  DateTime? doneAt;
@override final  DateTime? createdAt;

/// Create a copy of PracticePlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PracticePlanCopyWith<_PracticePlan> get copyWith => __$PracticePlanCopyWithImpl<_PracticePlan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PracticePlanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PracticePlan&&(identical(other.id, id) || other.id == id)&&(identical(other.traineeId, traineeId) || other.traineeId == traineeId)&&(identical(other.traineeName, traineeName) || other.traineeName == traineeName)&&(identical(other.trainerId, trainerId) || other.trainerId == trainerId)&&(identical(other.trainerName, trainerName) || other.trainerName == trainerName)&&(identical(other.title, title) || other.title == title)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&const DeepCollectionEquality().equals(other.exercises, exercises)&&(identical(other.isDone, isDone) || other.isDone == isDone)&&(identical(other.doneAt, doneAt) || other.doneAt == doneAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,traineeId,traineeName,trainerId,trainerName,title,scheduledDate,const DeepCollectionEquality().hash(exercises),isDone,doneAt,createdAt);

@override
String toString() {
  return 'PracticePlan(id: $id, traineeId: $traineeId, traineeName: $traineeName, trainerId: $trainerId, trainerName: $trainerName, title: $title, scheduledDate: $scheduledDate, exercises: $exercises, isDone: $isDone, doneAt: $doneAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PracticePlanCopyWith<$Res> implements $PracticePlanCopyWith<$Res> {
  factory _$PracticePlanCopyWith(_PracticePlan value, $Res Function(_PracticePlan) _then) = __$PracticePlanCopyWithImpl;
@override @useResult
$Res call({
 String id, String traineeId, String traineeName, String trainerId, String trainerName, String title, DateTime scheduledDate, List<PracticeExercise> exercises, bool isDone, DateTime? doneAt, DateTime? createdAt
});




}
/// @nodoc
class __$PracticePlanCopyWithImpl<$Res>
    implements _$PracticePlanCopyWith<$Res> {
  __$PracticePlanCopyWithImpl(this._self, this._then);

  final _PracticePlan _self;
  final $Res Function(_PracticePlan) _then;

/// Create a copy of PracticePlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? traineeId = null,Object? traineeName = null,Object? trainerId = null,Object? trainerName = null,Object? title = null,Object? scheduledDate = null,Object? exercises = null,Object? isDone = null,Object? doneAt = freezed,Object? createdAt = freezed,}) {
  return _then(_PracticePlan(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,traineeId: null == traineeId ? _self.traineeId : traineeId // ignore: cast_nullable_to_non_nullable
as String,traineeName: null == traineeName ? _self.traineeName : traineeName // ignore: cast_nullable_to_non_nullable
as String,trainerId: null == trainerId ? _self.trainerId : trainerId // ignore: cast_nullable_to_non_nullable
as String,trainerName: null == trainerName ? _self.trainerName : trainerName // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: null == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime,exercises: null == exercises ? _self.exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<PracticeExercise>,isDone: null == isDone ? _self.isDone : isDone // ignore: cast_nullable_to_non_nullable
as bool,doneAt: freezed == doneAt ? _self.doneAt : doneAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
