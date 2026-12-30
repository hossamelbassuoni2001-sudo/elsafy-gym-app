// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'level_change_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LevelChangeLog {

 String get id; String get traineeId; String get subscriptionId; TraineeLevel get fromLevel; TraineeLevel get toLevel; double get priceDifference; String get changedBy; String get changedByName; DateTime? get changedAt;
/// Create a copy of LevelChangeLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LevelChangeLogCopyWith<LevelChangeLog> get copyWith => _$LevelChangeLogCopyWithImpl<LevelChangeLog>(this as LevelChangeLog, _$identity);

  /// Serializes this LevelChangeLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LevelChangeLog&&(identical(other.id, id) || other.id == id)&&(identical(other.traineeId, traineeId) || other.traineeId == traineeId)&&(identical(other.subscriptionId, subscriptionId) || other.subscriptionId == subscriptionId)&&(identical(other.fromLevel, fromLevel) || other.fromLevel == fromLevel)&&(identical(other.toLevel, toLevel) || other.toLevel == toLevel)&&(identical(other.priceDifference, priceDifference) || other.priceDifference == priceDifference)&&(identical(other.changedBy, changedBy) || other.changedBy == changedBy)&&(identical(other.changedByName, changedByName) || other.changedByName == changedByName)&&(identical(other.changedAt, changedAt) || other.changedAt == changedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,traineeId,subscriptionId,fromLevel,toLevel,priceDifference,changedBy,changedByName,changedAt);

@override
String toString() {
  return 'LevelChangeLog(id: $id, traineeId: $traineeId, subscriptionId: $subscriptionId, fromLevel: $fromLevel, toLevel: $toLevel, priceDifference: $priceDifference, changedBy: $changedBy, changedByName: $changedByName, changedAt: $changedAt)';
}


}

/// @nodoc
abstract mixin class $LevelChangeLogCopyWith<$Res>  {
  factory $LevelChangeLogCopyWith(LevelChangeLog value, $Res Function(LevelChangeLog) _then) = _$LevelChangeLogCopyWithImpl;
@useResult
$Res call({
 String id, String traineeId, String subscriptionId, TraineeLevel fromLevel, TraineeLevel toLevel, double priceDifference, String changedBy, String changedByName, DateTime? changedAt
});




}
/// @nodoc
class _$LevelChangeLogCopyWithImpl<$Res>
    implements $LevelChangeLogCopyWith<$Res> {
  _$LevelChangeLogCopyWithImpl(this._self, this._then);

  final LevelChangeLog _self;
  final $Res Function(LevelChangeLog) _then;

/// Create a copy of LevelChangeLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? traineeId = null,Object? subscriptionId = null,Object? fromLevel = null,Object? toLevel = null,Object? priceDifference = null,Object? changedBy = null,Object? changedByName = null,Object? changedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,traineeId: null == traineeId ? _self.traineeId : traineeId // ignore: cast_nullable_to_non_nullable
as String,subscriptionId: null == subscriptionId ? _self.subscriptionId : subscriptionId // ignore: cast_nullable_to_non_nullable
as String,fromLevel: null == fromLevel ? _self.fromLevel : fromLevel // ignore: cast_nullable_to_non_nullable
as TraineeLevel,toLevel: null == toLevel ? _self.toLevel : toLevel // ignore: cast_nullable_to_non_nullable
as TraineeLevel,priceDifference: null == priceDifference ? _self.priceDifference : priceDifference // ignore: cast_nullable_to_non_nullable
as double,changedBy: null == changedBy ? _self.changedBy : changedBy // ignore: cast_nullable_to_non_nullable
as String,changedByName: null == changedByName ? _self.changedByName : changedByName // ignore: cast_nullable_to_non_nullable
as String,changedAt: freezed == changedAt ? _self.changedAt : changedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [LevelChangeLog].
extension LevelChangeLogPatterns on LevelChangeLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LevelChangeLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LevelChangeLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LevelChangeLog value)  $default,){
final _that = this;
switch (_that) {
case _LevelChangeLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LevelChangeLog value)?  $default,){
final _that = this;
switch (_that) {
case _LevelChangeLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String traineeId,  String subscriptionId,  TraineeLevel fromLevel,  TraineeLevel toLevel,  double priceDifference,  String changedBy,  String changedByName,  DateTime? changedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LevelChangeLog() when $default != null:
return $default(_that.id,_that.traineeId,_that.subscriptionId,_that.fromLevel,_that.toLevel,_that.priceDifference,_that.changedBy,_that.changedByName,_that.changedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String traineeId,  String subscriptionId,  TraineeLevel fromLevel,  TraineeLevel toLevel,  double priceDifference,  String changedBy,  String changedByName,  DateTime? changedAt)  $default,) {final _that = this;
switch (_that) {
case _LevelChangeLog():
return $default(_that.id,_that.traineeId,_that.subscriptionId,_that.fromLevel,_that.toLevel,_that.priceDifference,_that.changedBy,_that.changedByName,_that.changedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String traineeId,  String subscriptionId,  TraineeLevel fromLevel,  TraineeLevel toLevel,  double priceDifference,  String changedBy,  String changedByName,  DateTime? changedAt)?  $default,) {final _that = this;
switch (_that) {
case _LevelChangeLog() when $default != null:
return $default(_that.id,_that.traineeId,_that.subscriptionId,_that.fromLevel,_that.toLevel,_that.priceDifference,_that.changedBy,_that.changedByName,_that.changedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LevelChangeLog implements LevelChangeLog {
  const _LevelChangeLog({required this.id, required this.traineeId, required this.subscriptionId, required this.fromLevel, required this.toLevel, required this.priceDifference, required this.changedBy, required this.changedByName, this.changedAt});
  factory _LevelChangeLog.fromJson(Map<String, dynamic> json) => _$LevelChangeLogFromJson(json);

@override final  String id;
@override final  String traineeId;
@override final  String subscriptionId;
@override final  TraineeLevel fromLevel;
@override final  TraineeLevel toLevel;
@override final  double priceDifference;
@override final  String changedBy;
@override final  String changedByName;
@override final  DateTime? changedAt;

/// Create a copy of LevelChangeLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LevelChangeLogCopyWith<_LevelChangeLog> get copyWith => __$LevelChangeLogCopyWithImpl<_LevelChangeLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LevelChangeLogToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LevelChangeLog&&(identical(other.id, id) || other.id == id)&&(identical(other.traineeId, traineeId) || other.traineeId == traineeId)&&(identical(other.subscriptionId, subscriptionId) || other.subscriptionId == subscriptionId)&&(identical(other.fromLevel, fromLevel) || other.fromLevel == fromLevel)&&(identical(other.toLevel, toLevel) || other.toLevel == toLevel)&&(identical(other.priceDifference, priceDifference) || other.priceDifference == priceDifference)&&(identical(other.changedBy, changedBy) || other.changedBy == changedBy)&&(identical(other.changedByName, changedByName) || other.changedByName == changedByName)&&(identical(other.changedAt, changedAt) || other.changedAt == changedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,traineeId,subscriptionId,fromLevel,toLevel,priceDifference,changedBy,changedByName,changedAt);

@override
String toString() {
  return 'LevelChangeLog(id: $id, traineeId: $traineeId, subscriptionId: $subscriptionId, fromLevel: $fromLevel, toLevel: $toLevel, priceDifference: $priceDifference, changedBy: $changedBy, changedByName: $changedByName, changedAt: $changedAt)';
}


}

/// @nodoc
abstract mixin class _$LevelChangeLogCopyWith<$Res> implements $LevelChangeLogCopyWith<$Res> {
  factory _$LevelChangeLogCopyWith(_LevelChangeLog value, $Res Function(_LevelChangeLog) _then) = __$LevelChangeLogCopyWithImpl;
@override @useResult
$Res call({
 String id, String traineeId, String subscriptionId, TraineeLevel fromLevel, TraineeLevel toLevel, double priceDifference, String changedBy, String changedByName, DateTime? changedAt
});




}
/// @nodoc
class __$LevelChangeLogCopyWithImpl<$Res>
    implements _$LevelChangeLogCopyWith<$Res> {
  __$LevelChangeLogCopyWithImpl(this._self, this._then);

  final _LevelChangeLog _self;
  final $Res Function(_LevelChangeLog) _then;

/// Create a copy of LevelChangeLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? traineeId = null,Object? subscriptionId = null,Object? fromLevel = null,Object? toLevel = null,Object? priceDifference = null,Object? changedBy = null,Object? changedByName = null,Object? changedAt = freezed,}) {
  return _then(_LevelChangeLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,traineeId: null == traineeId ? _self.traineeId : traineeId // ignore: cast_nullable_to_non_nullable
as String,subscriptionId: null == subscriptionId ? _self.subscriptionId : subscriptionId // ignore: cast_nullable_to_non_nullable
as String,fromLevel: null == fromLevel ? _self.fromLevel : fromLevel // ignore: cast_nullable_to_non_nullable
as TraineeLevel,toLevel: null == toLevel ? _self.toLevel : toLevel // ignore: cast_nullable_to_non_nullable
as TraineeLevel,priceDifference: null == priceDifference ? _self.priceDifference : priceDifference // ignore: cast_nullable_to_non_nullable
as double,changedBy: null == changedBy ? _self.changedBy : changedBy // ignore: cast_nullable_to_non_nullable
as String,changedByName: null == changedByName ? _self.changedByName : changedByName // ignore: cast_nullable_to_non_nullable
as String,changedAt: freezed == changedAt ? _self.changedAt : changedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
