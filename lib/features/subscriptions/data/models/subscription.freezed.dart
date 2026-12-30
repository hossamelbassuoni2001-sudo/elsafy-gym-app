// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Subscription {

 String get id; String get traineeId; String get traineeName; TraineeLevel get level; int get durationMonths; DateTime get startDate; DateTime get endDate; double get basePrice; String? get discountId; String? get discountTitle; double get discountAmount; double get finalAmount; String get recordedBy; String get recordedByName; bool get isRenewal; DateTime? get paidAt;
/// Create a copy of Subscription
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionCopyWith<Subscription> get copyWith => _$SubscriptionCopyWithImpl<Subscription>(this as Subscription, _$identity);

  /// Serializes this Subscription to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Subscription&&(identical(other.id, id) || other.id == id)&&(identical(other.traineeId, traineeId) || other.traineeId == traineeId)&&(identical(other.traineeName, traineeName) || other.traineeName == traineeName)&&(identical(other.level, level) || other.level == level)&&(identical(other.durationMonths, durationMonths) || other.durationMonths == durationMonths)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&(identical(other.discountId, discountId) || other.discountId == discountId)&&(identical(other.discountTitle, discountTitle) || other.discountTitle == discountTitle)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.finalAmount, finalAmount) || other.finalAmount == finalAmount)&&(identical(other.recordedBy, recordedBy) || other.recordedBy == recordedBy)&&(identical(other.recordedByName, recordedByName) || other.recordedByName == recordedByName)&&(identical(other.isRenewal, isRenewal) || other.isRenewal == isRenewal)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,traineeId,traineeName,level,durationMonths,startDate,endDate,basePrice,discountId,discountTitle,discountAmount,finalAmount,recordedBy,recordedByName,isRenewal,paidAt);

@override
String toString() {
  return 'Subscription(id: $id, traineeId: $traineeId, traineeName: $traineeName, level: $level, durationMonths: $durationMonths, startDate: $startDate, endDate: $endDate, basePrice: $basePrice, discountId: $discountId, discountTitle: $discountTitle, discountAmount: $discountAmount, finalAmount: $finalAmount, recordedBy: $recordedBy, recordedByName: $recordedByName, isRenewal: $isRenewal, paidAt: $paidAt)';
}


}

/// @nodoc
abstract mixin class $SubscriptionCopyWith<$Res>  {
  factory $SubscriptionCopyWith(Subscription value, $Res Function(Subscription) _then) = _$SubscriptionCopyWithImpl;
@useResult
$Res call({
 String id, String traineeId, String traineeName, TraineeLevel level, int durationMonths, DateTime startDate, DateTime endDate, double basePrice, String? discountId, String? discountTitle, double discountAmount, double finalAmount, String recordedBy, String recordedByName, bool isRenewal, DateTime? paidAt
});




}
/// @nodoc
class _$SubscriptionCopyWithImpl<$Res>
    implements $SubscriptionCopyWith<$Res> {
  _$SubscriptionCopyWithImpl(this._self, this._then);

  final Subscription _self;
  final $Res Function(Subscription) _then;

/// Create a copy of Subscription
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? traineeId = null,Object? traineeName = null,Object? level = null,Object? durationMonths = null,Object? startDate = null,Object? endDate = null,Object? basePrice = null,Object? discountId = freezed,Object? discountTitle = freezed,Object? discountAmount = null,Object? finalAmount = null,Object? recordedBy = null,Object? recordedByName = null,Object? isRenewal = null,Object? paidAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,traineeId: null == traineeId ? _self.traineeId : traineeId // ignore: cast_nullable_to_non_nullable
as String,traineeName: null == traineeName ? _self.traineeName : traineeName // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as TraineeLevel,durationMonths: null == durationMonths ? _self.durationMonths : durationMonths // ignore: cast_nullable_to_non_nullable
as int,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double,discountId: freezed == discountId ? _self.discountId : discountId // ignore: cast_nullable_to_non_nullable
as String?,discountTitle: freezed == discountTitle ? _self.discountTitle : discountTitle // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,finalAmount: null == finalAmount ? _self.finalAmount : finalAmount // ignore: cast_nullable_to_non_nullable
as double,recordedBy: null == recordedBy ? _self.recordedBy : recordedBy // ignore: cast_nullable_to_non_nullable
as String,recordedByName: null == recordedByName ? _self.recordedByName : recordedByName // ignore: cast_nullable_to_non_nullable
as String,isRenewal: null == isRenewal ? _self.isRenewal : isRenewal // ignore: cast_nullable_to_non_nullable
as bool,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Subscription].
extension SubscriptionPatterns on Subscription {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Subscription value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Subscription() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Subscription value)  $default,){
final _that = this;
switch (_that) {
case _Subscription():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Subscription value)?  $default,){
final _that = this;
switch (_that) {
case _Subscription() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String traineeId,  String traineeName,  TraineeLevel level,  int durationMonths,  DateTime startDate,  DateTime endDate,  double basePrice,  String? discountId,  String? discountTitle,  double discountAmount,  double finalAmount,  String recordedBy,  String recordedByName,  bool isRenewal,  DateTime? paidAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Subscription() when $default != null:
return $default(_that.id,_that.traineeId,_that.traineeName,_that.level,_that.durationMonths,_that.startDate,_that.endDate,_that.basePrice,_that.discountId,_that.discountTitle,_that.discountAmount,_that.finalAmount,_that.recordedBy,_that.recordedByName,_that.isRenewal,_that.paidAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String traineeId,  String traineeName,  TraineeLevel level,  int durationMonths,  DateTime startDate,  DateTime endDate,  double basePrice,  String? discountId,  String? discountTitle,  double discountAmount,  double finalAmount,  String recordedBy,  String recordedByName,  bool isRenewal,  DateTime? paidAt)  $default,) {final _that = this;
switch (_that) {
case _Subscription():
return $default(_that.id,_that.traineeId,_that.traineeName,_that.level,_that.durationMonths,_that.startDate,_that.endDate,_that.basePrice,_that.discountId,_that.discountTitle,_that.discountAmount,_that.finalAmount,_that.recordedBy,_that.recordedByName,_that.isRenewal,_that.paidAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String traineeId,  String traineeName,  TraineeLevel level,  int durationMonths,  DateTime startDate,  DateTime endDate,  double basePrice,  String? discountId,  String? discountTitle,  double discountAmount,  double finalAmount,  String recordedBy,  String recordedByName,  bool isRenewal,  DateTime? paidAt)?  $default,) {final _that = this;
switch (_that) {
case _Subscription() when $default != null:
return $default(_that.id,_that.traineeId,_that.traineeName,_that.level,_that.durationMonths,_that.startDate,_that.endDate,_that.basePrice,_that.discountId,_that.discountTitle,_that.discountAmount,_that.finalAmount,_that.recordedBy,_that.recordedByName,_that.isRenewal,_that.paidAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Subscription extends Subscription {
  const _Subscription({required this.id, required this.traineeId, required this.traineeName, required this.level, required this.durationMonths, required this.startDate, required this.endDate, required this.basePrice, this.discountId, this.discountTitle, this.discountAmount = 0, required this.finalAmount, required this.recordedBy, required this.recordedByName, this.isRenewal = false, this.paidAt}): super._();
  factory _Subscription.fromJson(Map<String, dynamic> json) => _$SubscriptionFromJson(json);

@override final  String id;
@override final  String traineeId;
@override final  String traineeName;
@override final  TraineeLevel level;
@override final  int durationMonths;
@override final  DateTime startDate;
@override final  DateTime endDate;
@override final  double basePrice;
@override final  String? discountId;
@override final  String? discountTitle;
@override@JsonKey() final  double discountAmount;
@override final  double finalAmount;
@override final  String recordedBy;
@override final  String recordedByName;
@override@JsonKey() final  bool isRenewal;
@override final  DateTime? paidAt;

/// Create a copy of Subscription
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionCopyWith<_Subscription> get copyWith => __$SubscriptionCopyWithImpl<_Subscription>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Subscription&&(identical(other.id, id) || other.id == id)&&(identical(other.traineeId, traineeId) || other.traineeId == traineeId)&&(identical(other.traineeName, traineeName) || other.traineeName == traineeName)&&(identical(other.level, level) || other.level == level)&&(identical(other.durationMonths, durationMonths) || other.durationMonths == durationMonths)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&(identical(other.discountId, discountId) || other.discountId == discountId)&&(identical(other.discountTitle, discountTitle) || other.discountTitle == discountTitle)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.finalAmount, finalAmount) || other.finalAmount == finalAmount)&&(identical(other.recordedBy, recordedBy) || other.recordedBy == recordedBy)&&(identical(other.recordedByName, recordedByName) || other.recordedByName == recordedByName)&&(identical(other.isRenewal, isRenewal) || other.isRenewal == isRenewal)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,traineeId,traineeName,level,durationMonths,startDate,endDate,basePrice,discountId,discountTitle,discountAmount,finalAmount,recordedBy,recordedByName,isRenewal,paidAt);

@override
String toString() {
  return 'Subscription(id: $id, traineeId: $traineeId, traineeName: $traineeName, level: $level, durationMonths: $durationMonths, startDate: $startDate, endDate: $endDate, basePrice: $basePrice, discountId: $discountId, discountTitle: $discountTitle, discountAmount: $discountAmount, finalAmount: $finalAmount, recordedBy: $recordedBy, recordedByName: $recordedByName, isRenewal: $isRenewal, paidAt: $paidAt)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionCopyWith<$Res> implements $SubscriptionCopyWith<$Res> {
  factory _$SubscriptionCopyWith(_Subscription value, $Res Function(_Subscription) _then) = __$SubscriptionCopyWithImpl;
@override @useResult
$Res call({
 String id, String traineeId, String traineeName, TraineeLevel level, int durationMonths, DateTime startDate, DateTime endDate, double basePrice, String? discountId, String? discountTitle, double discountAmount, double finalAmount, String recordedBy, String recordedByName, bool isRenewal, DateTime? paidAt
});




}
/// @nodoc
class __$SubscriptionCopyWithImpl<$Res>
    implements _$SubscriptionCopyWith<$Res> {
  __$SubscriptionCopyWithImpl(this._self, this._then);

  final _Subscription _self;
  final $Res Function(_Subscription) _then;

/// Create a copy of Subscription
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? traineeId = null,Object? traineeName = null,Object? level = null,Object? durationMonths = null,Object? startDate = null,Object? endDate = null,Object? basePrice = null,Object? discountId = freezed,Object? discountTitle = freezed,Object? discountAmount = null,Object? finalAmount = null,Object? recordedBy = null,Object? recordedByName = null,Object? isRenewal = null,Object? paidAt = freezed,}) {
  return _then(_Subscription(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,traineeId: null == traineeId ? _self.traineeId : traineeId // ignore: cast_nullable_to_non_nullable
as String,traineeName: null == traineeName ? _self.traineeName : traineeName // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as TraineeLevel,durationMonths: null == durationMonths ? _self.durationMonths : durationMonths // ignore: cast_nullable_to_non_nullable
as int,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double,discountId: freezed == discountId ? _self.discountId : discountId // ignore: cast_nullable_to_non_nullable
as String?,discountTitle: freezed == discountTitle ? _self.discountTitle : discountTitle // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,finalAmount: null == finalAmount ? _self.finalAmount : finalAmount // ignore: cast_nullable_to_non_nullable
as double,recordedBy: null == recordedBy ? _self.recordedBy : recordedBy // ignore: cast_nullable_to_non_nullable
as String,recordedByName: null == recordedByName ? _self.recordedByName : recordedByName // ignore: cast_nullable_to_non_nullable
as String,isRenewal: null == isRenewal ? _self.isRenewal : isRenewal // ignore: cast_nullable_to_non_nullable
as bool,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
