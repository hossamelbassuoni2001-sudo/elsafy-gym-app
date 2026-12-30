// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upgrade_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpgradeRequest {

 String get id; String get requestCode; String get traineeId; String get traineeName; UpgradeType get type; int get durationMonths; double get estimatedAmount; double? get confirmedAmount; UpgradeRequestStatus get status; DateTime? get requestedAt; String? get reviewedBy; DateTime? get reviewedAt;
/// Create a copy of UpgradeRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpgradeRequestCopyWith<UpgradeRequest> get copyWith => _$UpgradeRequestCopyWithImpl<UpgradeRequest>(this as UpgradeRequest, _$identity);

  /// Serializes this UpgradeRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpgradeRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.requestCode, requestCode) || other.requestCode == requestCode)&&(identical(other.traineeId, traineeId) || other.traineeId == traineeId)&&(identical(other.traineeName, traineeName) || other.traineeName == traineeName)&&(identical(other.type, type) || other.type == type)&&(identical(other.durationMonths, durationMonths) || other.durationMonths == durationMonths)&&(identical(other.estimatedAmount, estimatedAmount) || other.estimatedAmount == estimatedAmount)&&(identical(other.confirmedAmount, confirmedAmount) || other.confirmedAmount == confirmedAmount)&&(identical(other.status, status) || other.status == status)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.reviewedBy, reviewedBy) || other.reviewedBy == reviewedBy)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,requestCode,traineeId,traineeName,type,durationMonths,estimatedAmount,confirmedAmount,status,requestedAt,reviewedBy,reviewedAt);

@override
String toString() {
  return 'UpgradeRequest(id: $id, requestCode: $requestCode, traineeId: $traineeId, traineeName: $traineeName, type: $type, durationMonths: $durationMonths, estimatedAmount: $estimatedAmount, confirmedAmount: $confirmedAmount, status: $status, requestedAt: $requestedAt, reviewedBy: $reviewedBy, reviewedAt: $reviewedAt)';
}


}

/// @nodoc
abstract mixin class $UpgradeRequestCopyWith<$Res>  {
  factory $UpgradeRequestCopyWith(UpgradeRequest value, $Res Function(UpgradeRequest) _then) = _$UpgradeRequestCopyWithImpl;
@useResult
$Res call({
 String id, String requestCode, String traineeId, String traineeName, UpgradeType type, int durationMonths, double estimatedAmount, double? confirmedAmount, UpgradeRequestStatus status, DateTime? requestedAt, String? reviewedBy, DateTime? reviewedAt
});




}
/// @nodoc
class _$UpgradeRequestCopyWithImpl<$Res>
    implements $UpgradeRequestCopyWith<$Res> {
  _$UpgradeRequestCopyWithImpl(this._self, this._then);

  final UpgradeRequest _self;
  final $Res Function(UpgradeRequest) _then;

/// Create a copy of UpgradeRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? requestCode = null,Object? traineeId = null,Object? traineeName = null,Object? type = null,Object? durationMonths = null,Object? estimatedAmount = null,Object? confirmedAmount = freezed,Object? status = null,Object? requestedAt = freezed,Object? reviewedBy = freezed,Object? reviewedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,requestCode: null == requestCode ? _self.requestCode : requestCode // ignore: cast_nullable_to_non_nullable
as String,traineeId: null == traineeId ? _self.traineeId : traineeId // ignore: cast_nullable_to_non_nullable
as String,traineeName: null == traineeName ? _self.traineeName : traineeName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as UpgradeType,durationMonths: null == durationMonths ? _self.durationMonths : durationMonths // ignore: cast_nullable_to_non_nullable
as int,estimatedAmount: null == estimatedAmount ? _self.estimatedAmount : estimatedAmount // ignore: cast_nullable_to_non_nullable
as double,confirmedAmount: freezed == confirmedAmount ? _self.confirmedAmount : confirmedAmount // ignore: cast_nullable_to_non_nullable
as double?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UpgradeRequestStatus,requestedAt: freezed == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reviewedBy: freezed == reviewedBy ? _self.reviewedBy : reviewedBy // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpgradeRequest].
extension UpgradeRequestPatterns on UpgradeRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpgradeRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpgradeRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpgradeRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpgradeRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpgradeRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpgradeRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String requestCode,  String traineeId,  String traineeName,  UpgradeType type,  int durationMonths,  double estimatedAmount,  double? confirmedAmount,  UpgradeRequestStatus status,  DateTime? requestedAt,  String? reviewedBy,  DateTime? reviewedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpgradeRequest() when $default != null:
return $default(_that.id,_that.requestCode,_that.traineeId,_that.traineeName,_that.type,_that.durationMonths,_that.estimatedAmount,_that.confirmedAmount,_that.status,_that.requestedAt,_that.reviewedBy,_that.reviewedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String requestCode,  String traineeId,  String traineeName,  UpgradeType type,  int durationMonths,  double estimatedAmount,  double? confirmedAmount,  UpgradeRequestStatus status,  DateTime? requestedAt,  String? reviewedBy,  DateTime? reviewedAt)  $default,) {final _that = this;
switch (_that) {
case _UpgradeRequest():
return $default(_that.id,_that.requestCode,_that.traineeId,_that.traineeName,_that.type,_that.durationMonths,_that.estimatedAmount,_that.confirmedAmount,_that.status,_that.requestedAt,_that.reviewedBy,_that.reviewedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String requestCode,  String traineeId,  String traineeName,  UpgradeType type,  int durationMonths,  double estimatedAmount,  double? confirmedAmount,  UpgradeRequestStatus status,  DateTime? requestedAt,  String? reviewedBy,  DateTime? reviewedAt)?  $default,) {final _that = this;
switch (_that) {
case _UpgradeRequest() when $default != null:
return $default(_that.id,_that.requestCode,_that.traineeId,_that.traineeName,_that.type,_that.durationMonths,_that.estimatedAmount,_that.confirmedAmount,_that.status,_that.requestedAt,_that.reviewedBy,_that.reviewedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpgradeRequest implements UpgradeRequest {
  const _UpgradeRequest({required this.id, required this.requestCode, required this.traineeId, required this.traineeName, required this.type, this.durationMonths = 1, required this.estimatedAmount, this.confirmedAmount, required this.status, this.requestedAt, this.reviewedBy, this.reviewedAt});
  factory _UpgradeRequest.fromJson(Map<String, dynamic> json) => _$UpgradeRequestFromJson(json);

@override final  String id;
@override final  String requestCode;
@override final  String traineeId;
@override final  String traineeName;
@override final  UpgradeType type;
@override@JsonKey() final  int durationMonths;
@override final  double estimatedAmount;
@override final  double? confirmedAmount;
@override final  UpgradeRequestStatus status;
@override final  DateTime? requestedAt;
@override final  String? reviewedBy;
@override final  DateTime? reviewedAt;

/// Create a copy of UpgradeRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpgradeRequestCopyWith<_UpgradeRequest> get copyWith => __$UpgradeRequestCopyWithImpl<_UpgradeRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpgradeRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpgradeRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.requestCode, requestCode) || other.requestCode == requestCode)&&(identical(other.traineeId, traineeId) || other.traineeId == traineeId)&&(identical(other.traineeName, traineeName) || other.traineeName == traineeName)&&(identical(other.type, type) || other.type == type)&&(identical(other.durationMonths, durationMonths) || other.durationMonths == durationMonths)&&(identical(other.estimatedAmount, estimatedAmount) || other.estimatedAmount == estimatedAmount)&&(identical(other.confirmedAmount, confirmedAmount) || other.confirmedAmount == confirmedAmount)&&(identical(other.status, status) || other.status == status)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.reviewedBy, reviewedBy) || other.reviewedBy == reviewedBy)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,requestCode,traineeId,traineeName,type,durationMonths,estimatedAmount,confirmedAmount,status,requestedAt,reviewedBy,reviewedAt);

@override
String toString() {
  return 'UpgradeRequest(id: $id, requestCode: $requestCode, traineeId: $traineeId, traineeName: $traineeName, type: $type, durationMonths: $durationMonths, estimatedAmount: $estimatedAmount, confirmedAmount: $confirmedAmount, status: $status, requestedAt: $requestedAt, reviewedBy: $reviewedBy, reviewedAt: $reviewedAt)';
}


}

/// @nodoc
abstract mixin class _$UpgradeRequestCopyWith<$Res> implements $UpgradeRequestCopyWith<$Res> {
  factory _$UpgradeRequestCopyWith(_UpgradeRequest value, $Res Function(_UpgradeRequest) _then) = __$UpgradeRequestCopyWithImpl;
@override @useResult
$Res call({
 String id, String requestCode, String traineeId, String traineeName, UpgradeType type, int durationMonths, double estimatedAmount, double? confirmedAmount, UpgradeRequestStatus status, DateTime? requestedAt, String? reviewedBy, DateTime? reviewedAt
});




}
/// @nodoc
class __$UpgradeRequestCopyWithImpl<$Res>
    implements _$UpgradeRequestCopyWith<$Res> {
  __$UpgradeRequestCopyWithImpl(this._self, this._then);

  final _UpgradeRequest _self;
  final $Res Function(_UpgradeRequest) _then;

/// Create a copy of UpgradeRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? requestCode = null,Object? traineeId = null,Object? traineeName = null,Object? type = null,Object? durationMonths = null,Object? estimatedAmount = null,Object? confirmedAmount = freezed,Object? status = null,Object? requestedAt = freezed,Object? reviewedBy = freezed,Object? reviewedAt = freezed,}) {
  return _then(_UpgradeRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,requestCode: null == requestCode ? _self.requestCode : requestCode // ignore: cast_nullable_to_non_nullable
as String,traineeId: null == traineeId ? _self.traineeId : traineeId // ignore: cast_nullable_to_non_nullable
as String,traineeName: null == traineeName ? _self.traineeName : traineeName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as UpgradeType,durationMonths: null == durationMonths ? _self.durationMonths : durationMonths // ignore: cast_nullable_to_non_nullable
as int,estimatedAmount: null == estimatedAmount ? _self.estimatedAmount : estimatedAmount // ignore: cast_nullable_to_non_nullable
as double,confirmedAmount: freezed == confirmedAmount ? _self.confirmedAmount : confirmedAmount // ignore: cast_nullable_to_non_nullable
as double?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UpgradeRequestStatus,requestedAt: freezed == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reviewedBy: freezed == reviewedBy ? _self.reviewedBy : reviewedBy // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
