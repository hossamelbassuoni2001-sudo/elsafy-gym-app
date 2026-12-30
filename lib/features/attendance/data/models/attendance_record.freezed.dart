// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceRecord {

 String get id; String get dateKey; String get traineeId; String get traineeName; TraineeLevel get level; AttendanceStatus get status; DateTime get checkInAt; String get checkInBy; CheckInMethod get checkInMethod; String? get checkInCode; DateTime? get checkOutAt; CheckOutMethod? get checkOutMethod; String? get checkOutBy; String? get exitToken;
/// Create a copy of AttendanceRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceRecordCopyWith<AttendanceRecord> get copyWith => _$AttendanceRecordCopyWithImpl<AttendanceRecord>(this as AttendanceRecord, _$identity);

  /// Serializes this AttendanceRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.dateKey, dateKey) || other.dateKey == dateKey)&&(identical(other.traineeId, traineeId) || other.traineeId == traineeId)&&(identical(other.traineeName, traineeName) || other.traineeName == traineeName)&&(identical(other.level, level) || other.level == level)&&(identical(other.status, status) || other.status == status)&&(identical(other.checkInAt, checkInAt) || other.checkInAt == checkInAt)&&(identical(other.checkInBy, checkInBy) || other.checkInBy == checkInBy)&&(identical(other.checkInMethod, checkInMethod) || other.checkInMethod == checkInMethod)&&(identical(other.checkInCode, checkInCode) || other.checkInCode == checkInCode)&&(identical(other.checkOutAt, checkOutAt) || other.checkOutAt == checkOutAt)&&(identical(other.checkOutMethod, checkOutMethod) || other.checkOutMethod == checkOutMethod)&&(identical(other.checkOutBy, checkOutBy) || other.checkOutBy == checkOutBy)&&(identical(other.exitToken, exitToken) || other.exitToken == exitToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,dateKey,traineeId,traineeName,level,status,checkInAt,checkInBy,checkInMethod,checkInCode,checkOutAt,checkOutMethod,checkOutBy,exitToken);

@override
String toString() {
  return 'AttendanceRecord(id: $id, dateKey: $dateKey, traineeId: $traineeId, traineeName: $traineeName, level: $level, status: $status, checkInAt: $checkInAt, checkInBy: $checkInBy, checkInMethod: $checkInMethod, checkInCode: $checkInCode, checkOutAt: $checkOutAt, checkOutMethod: $checkOutMethod, checkOutBy: $checkOutBy, exitToken: $exitToken)';
}


}

/// @nodoc
abstract mixin class $AttendanceRecordCopyWith<$Res>  {
  factory $AttendanceRecordCopyWith(AttendanceRecord value, $Res Function(AttendanceRecord) _then) = _$AttendanceRecordCopyWithImpl;
@useResult
$Res call({
 String id, String dateKey, String traineeId, String traineeName, TraineeLevel level, AttendanceStatus status, DateTime checkInAt, String checkInBy, CheckInMethod checkInMethod, String? checkInCode, DateTime? checkOutAt, CheckOutMethod? checkOutMethod, String? checkOutBy, String? exitToken
});




}
/// @nodoc
class _$AttendanceRecordCopyWithImpl<$Res>
    implements $AttendanceRecordCopyWith<$Res> {
  _$AttendanceRecordCopyWithImpl(this._self, this._then);

  final AttendanceRecord _self;
  final $Res Function(AttendanceRecord) _then;

/// Create a copy of AttendanceRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dateKey = null,Object? traineeId = null,Object? traineeName = null,Object? level = null,Object? status = null,Object? checkInAt = null,Object? checkInBy = null,Object? checkInMethod = null,Object? checkInCode = freezed,Object? checkOutAt = freezed,Object? checkOutMethod = freezed,Object? checkOutBy = freezed,Object? exitToken = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dateKey: null == dateKey ? _self.dateKey : dateKey // ignore: cast_nullable_to_non_nullable
as String,traineeId: null == traineeId ? _self.traineeId : traineeId // ignore: cast_nullable_to_non_nullable
as String,traineeName: null == traineeName ? _self.traineeName : traineeName // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as TraineeLevel,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AttendanceStatus,checkInAt: null == checkInAt ? _self.checkInAt : checkInAt // ignore: cast_nullable_to_non_nullable
as DateTime,checkInBy: null == checkInBy ? _self.checkInBy : checkInBy // ignore: cast_nullable_to_non_nullable
as String,checkInMethod: null == checkInMethod ? _self.checkInMethod : checkInMethod // ignore: cast_nullable_to_non_nullable
as CheckInMethod,checkInCode: freezed == checkInCode ? _self.checkInCode : checkInCode // ignore: cast_nullable_to_non_nullable
as String?,checkOutAt: freezed == checkOutAt ? _self.checkOutAt : checkOutAt // ignore: cast_nullable_to_non_nullable
as DateTime?,checkOutMethod: freezed == checkOutMethod ? _self.checkOutMethod : checkOutMethod // ignore: cast_nullable_to_non_nullable
as CheckOutMethod?,checkOutBy: freezed == checkOutBy ? _self.checkOutBy : checkOutBy // ignore: cast_nullable_to_non_nullable
as String?,exitToken: freezed == exitToken ? _self.exitToken : exitToken // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceRecord].
extension AttendanceRecordPatterns on AttendanceRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceRecord value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceRecord value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String dateKey,  String traineeId,  String traineeName,  TraineeLevel level,  AttendanceStatus status,  DateTime checkInAt,  String checkInBy,  CheckInMethod checkInMethod,  String? checkInCode,  DateTime? checkOutAt,  CheckOutMethod? checkOutMethod,  String? checkOutBy,  String? exitToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceRecord() when $default != null:
return $default(_that.id,_that.dateKey,_that.traineeId,_that.traineeName,_that.level,_that.status,_that.checkInAt,_that.checkInBy,_that.checkInMethod,_that.checkInCode,_that.checkOutAt,_that.checkOutMethod,_that.checkOutBy,_that.exitToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String dateKey,  String traineeId,  String traineeName,  TraineeLevel level,  AttendanceStatus status,  DateTime checkInAt,  String checkInBy,  CheckInMethod checkInMethod,  String? checkInCode,  DateTime? checkOutAt,  CheckOutMethod? checkOutMethod,  String? checkOutBy,  String? exitToken)  $default,) {final _that = this;
switch (_that) {
case _AttendanceRecord():
return $default(_that.id,_that.dateKey,_that.traineeId,_that.traineeName,_that.level,_that.status,_that.checkInAt,_that.checkInBy,_that.checkInMethod,_that.checkInCode,_that.checkOutAt,_that.checkOutMethod,_that.checkOutBy,_that.exitToken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String dateKey,  String traineeId,  String traineeName,  TraineeLevel level,  AttendanceStatus status,  DateTime checkInAt,  String checkInBy,  CheckInMethod checkInMethod,  String? checkInCode,  DateTime? checkOutAt,  CheckOutMethod? checkOutMethod,  String? checkOutBy,  String? exitToken)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceRecord() when $default != null:
return $default(_that.id,_that.dateKey,_that.traineeId,_that.traineeName,_that.level,_that.status,_that.checkInAt,_that.checkInBy,_that.checkInMethod,_that.checkInCode,_that.checkOutAt,_that.checkOutMethod,_that.checkOutBy,_that.exitToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceRecord extends AttendanceRecord {
  const _AttendanceRecord({required this.id, required this.dateKey, required this.traineeId, required this.traineeName, required this.level, required this.status, required this.checkInAt, required this.checkInBy, required this.checkInMethod, this.checkInCode, this.checkOutAt, this.checkOutMethod, this.checkOutBy, this.exitToken}): super._();
  factory _AttendanceRecord.fromJson(Map<String, dynamic> json) => _$AttendanceRecordFromJson(json);

@override final  String id;
@override final  String dateKey;
@override final  String traineeId;
@override final  String traineeName;
@override final  TraineeLevel level;
@override final  AttendanceStatus status;
@override final  DateTime checkInAt;
@override final  String checkInBy;
@override final  CheckInMethod checkInMethod;
@override final  String? checkInCode;
@override final  DateTime? checkOutAt;
@override final  CheckOutMethod? checkOutMethod;
@override final  String? checkOutBy;
@override final  String? exitToken;

/// Create a copy of AttendanceRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceRecordCopyWith<_AttendanceRecord> get copyWith => __$AttendanceRecordCopyWithImpl<_AttendanceRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceRecordToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.dateKey, dateKey) || other.dateKey == dateKey)&&(identical(other.traineeId, traineeId) || other.traineeId == traineeId)&&(identical(other.traineeName, traineeName) || other.traineeName == traineeName)&&(identical(other.level, level) || other.level == level)&&(identical(other.status, status) || other.status == status)&&(identical(other.checkInAt, checkInAt) || other.checkInAt == checkInAt)&&(identical(other.checkInBy, checkInBy) || other.checkInBy == checkInBy)&&(identical(other.checkInMethod, checkInMethod) || other.checkInMethod == checkInMethod)&&(identical(other.checkInCode, checkInCode) || other.checkInCode == checkInCode)&&(identical(other.checkOutAt, checkOutAt) || other.checkOutAt == checkOutAt)&&(identical(other.checkOutMethod, checkOutMethod) || other.checkOutMethod == checkOutMethod)&&(identical(other.checkOutBy, checkOutBy) || other.checkOutBy == checkOutBy)&&(identical(other.exitToken, exitToken) || other.exitToken == exitToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,dateKey,traineeId,traineeName,level,status,checkInAt,checkInBy,checkInMethod,checkInCode,checkOutAt,checkOutMethod,checkOutBy,exitToken);

@override
String toString() {
  return 'AttendanceRecord(id: $id, dateKey: $dateKey, traineeId: $traineeId, traineeName: $traineeName, level: $level, status: $status, checkInAt: $checkInAt, checkInBy: $checkInBy, checkInMethod: $checkInMethod, checkInCode: $checkInCode, checkOutAt: $checkOutAt, checkOutMethod: $checkOutMethod, checkOutBy: $checkOutBy, exitToken: $exitToken)';
}


}

/// @nodoc
abstract mixin class _$AttendanceRecordCopyWith<$Res> implements $AttendanceRecordCopyWith<$Res> {
  factory _$AttendanceRecordCopyWith(_AttendanceRecord value, $Res Function(_AttendanceRecord) _then) = __$AttendanceRecordCopyWithImpl;
@override @useResult
$Res call({
 String id, String dateKey, String traineeId, String traineeName, TraineeLevel level, AttendanceStatus status, DateTime checkInAt, String checkInBy, CheckInMethod checkInMethod, String? checkInCode, DateTime? checkOutAt, CheckOutMethod? checkOutMethod, String? checkOutBy, String? exitToken
});




}
/// @nodoc
class __$AttendanceRecordCopyWithImpl<$Res>
    implements _$AttendanceRecordCopyWith<$Res> {
  __$AttendanceRecordCopyWithImpl(this._self, this._then);

  final _AttendanceRecord _self;
  final $Res Function(_AttendanceRecord) _then;

/// Create a copy of AttendanceRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dateKey = null,Object? traineeId = null,Object? traineeName = null,Object? level = null,Object? status = null,Object? checkInAt = null,Object? checkInBy = null,Object? checkInMethod = null,Object? checkInCode = freezed,Object? checkOutAt = freezed,Object? checkOutMethod = freezed,Object? checkOutBy = freezed,Object? exitToken = freezed,}) {
  return _then(_AttendanceRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dateKey: null == dateKey ? _self.dateKey : dateKey // ignore: cast_nullable_to_non_nullable
as String,traineeId: null == traineeId ? _self.traineeId : traineeId // ignore: cast_nullable_to_non_nullable
as String,traineeName: null == traineeName ? _self.traineeName : traineeName // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as TraineeLevel,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AttendanceStatus,checkInAt: null == checkInAt ? _self.checkInAt : checkInAt // ignore: cast_nullable_to_non_nullable
as DateTime,checkInBy: null == checkInBy ? _self.checkInBy : checkInBy // ignore: cast_nullable_to_non_nullable
as String,checkInMethod: null == checkInMethod ? _self.checkInMethod : checkInMethod // ignore: cast_nullable_to_non_nullable
as CheckInMethod,checkInCode: freezed == checkInCode ? _self.checkInCode : checkInCode // ignore: cast_nullable_to_non_nullable
as String?,checkOutAt: freezed == checkOutAt ? _self.checkOutAt : checkOutAt // ignore: cast_nullable_to_non_nullable
as DateTime?,checkOutMethod: freezed == checkOutMethod ? _self.checkOutMethod : checkOutMethod // ignore: cast_nullable_to_non_nullable
as CheckOutMethod?,checkOutBy: freezed == checkOutBy ? _self.checkOutBy : checkOutBy // ignore: cast_nullable_to_non_nullable
as String?,exitToken: freezed == exitToken ? _self.exitToken : exitToken // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
