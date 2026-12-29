// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lease_vehicle.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaseVehicle {

 String? get id;@JsonKey(name: 'lease_id') String? get leaseId;@JsonKey(name: 'movement_id') String? get movementId;@JsonKey(name: 'vehicle_type') String get vehicleType;@JsonKey(name: 'registration_number') String get registrationNumber;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of LeaseVehicle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaseVehicleCopyWith<LeaseVehicle> get copyWith => _$LeaseVehicleCopyWithImpl<LeaseVehicle>(this as LeaseVehicle, _$identity);

  /// Serializes this LeaseVehicle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaseVehicle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaseVehicle&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.leaseId, _this.leaseId) || other.leaseId == _this.leaseId)&&(identical(other.movementId, _this.movementId) || other.movementId == _this.movementId)&&(identical(other.vehicleType, _this.vehicleType) || other.vehicleType == _this.vehicleType)&&(identical(other.registrationNumber, _this.registrationNumber) || other.registrationNumber == _this.registrationNumber)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaseVehicle;
  return Object.hash(runtimeType,_this.id,_this.leaseId,_this.movementId,_this.vehicleType,_this.registrationNumber,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as LeaseVehicle;
  return 'LeaseVehicle(id: ${_this.id}, leaseId: ${_this.leaseId}, movementId: ${_this.movementId}, vehicleType: ${_this.vehicleType}, registrationNumber: ${_this.registrationNumber}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $LeaseVehicleCopyWith<$Res>  {
  factory $LeaseVehicleCopyWith(LeaseVehicle value, $Res Function(LeaseVehicle) _then) = _$LeaseVehicleCopyWithImpl;
@useResult
$Res call({
 String? id,@JsonKey(name: 'lease_id') String? leaseId,@JsonKey(name: 'movement_id') String? movementId,@JsonKey(name: 'vehicle_type') String vehicleType,@JsonKey(name: 'registration_number') String registrationNumber,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$LeaseVehicleCopyWithImpl<$Res>
    implements $LeaseVehicleCopyWith<$Res> {
  _$LeaseVehicleCopyWithImpl(this._self, this._then);

  final LeaseVehicle _self;
  final $Res Function(LeaseVehicle) _then;

/// Create a copy of LeaseVehicle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? leaseId = freezed,Object? movementId = freezed,Object? vehicleType = null,Object? registrationNumber = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(LeaseVehicle(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,leaseId: freezed == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String?,movementId: freezed == movementId ? _self.movementId : movementId // ignore: cast_nullable_to_non_nullable
as String?,vehicleType: null == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as String,registrationNumber: null == registrationNumber ? _self.registrationNumber : registrationNumber // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaseVehicle].
extension LeaseVehiclePatterns on LeaseVehicle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaseVehicle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaseVehicle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaseVehicle value)  $default,){
final _that = this;
switch (_that) {
case _LeaseVehicle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaseVehicle value)?  $default,){
final _that = this;
switch (_that) {
case _LeaseVehicle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id, @JsonKey(name: 'lease_id')  String? leaseId, @JsonKey(name: 'movement_id')  String? movementId, @JsonKey(name: 'vehicle_type')  String vehicleType, @JsonKey(name: 'registration_number')  String registrationNumber, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaseVehicle() when $default != null:
return $default(_that.id,_that.leaseId,_that.movementId,_that.vehicleType,_that.registrationNumber,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id, @JsonKey(name: 'lease_id')  String? leaseId, @JsonKey(name: 'movement_id')  String? movementId, @JsonKey(name: 'vehicle_type')  String vehicleType, @JsonKey(name: 'registration_number')  String registrationNumber, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _LeaseVehicle():
return $default(_that.id,_that.leaseId,_that.movementId,_that.vehicleType,_that.registrationNumber,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id, @JsonKey(name: 'lease_id')  String? leaseId, @JsonKey(name: 'movement_id')  String? movementId, @JsonKey(name: 'vehicle_type')  String vehicleType, @JsonKey(name: 'registration_number')  String registrationNumber, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _LeaseVehicle() when $default != null:
return $default(_that.id,_that.leaseId,_that.movementId,_that.vehicleType,_that.registrationNumber,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaseVehicle implements LeaseVehicle {
  const _LeaseVehicle({this.id, @JsonKey(name: 'lease_id') this.leaseId, @JsonKey(name: 'movement_id') this.movementId, @JsonKey(name: 'vehicle_type') required this.vehicleType, @JsonKey(name: 'registration_number') required this.registrationNumber, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt});
  factory _LeaseVehicle.fromJson(Map<String, dynamic> json) => _$LeaseVehicleFromJson(json);

@override final  String? id;
@override@JsonKey(name: 'lease_id') final  String? leaseId;
@override@JsonKey(name: 'movement_id') final  String? movementId;
@override@JsonKey(name: 'vehicle_type') final  String vehicleType;
@override@JsonKey(name: 'registration_number') final  String registrationNumber;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of LeaseVehicle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaseVehicleCopyWith<_LeaseVehicle> get copyWith => __$LeaseVehicleCopyWithImpl<_LeaseVehicle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaseVehicleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaseVehicle&&(identical(other.id, id) || other.id == id)&&(identical(other.leaseId, leaseId) || other.leaseId == leaseId)&&(identical(other.movementId, movementId) || other.movementId == movementId)&&(identical(other.vehicleType, vehicleType) || other.vehicleType == vehicleType)&&(identical(other.registrationNumber, registrationNumber) || other.registrationNumber == registrationNumber)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,leaseId,movementId,vehicleType,registrationNumber,createdAt,updatedAt);
}

@override
String toString() {
    return 'LeaseVehicle(id: $id, leaseId: $leaseId, movementId: $movementId, vehicleType: $vehicleType, registrationNumber: $registrationNumber, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$LeaseVehicleCopyWith<$Res> implements $LeaseVehicleCopyWith<$Res> {
  factory _$LeaseVehicleCopyWith(_LeaseVehicle value, $Res Function(_LeaseVehicle) _then) = __$LeaseVehicleCopyWithImpl;
@override @useResult
$Res call({
 String? id,@JsonKey(name: 'lease_id') String? leaseId,@JsonKey(name: 'movement_id') String? movementId,@JsonKey(name: 'vehicle_type') String vehicleType,@JsonKey(name: 'registration_number') String registrationNumber,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$LeaseVehicleCopyWithImpl<$Res>
    implements _$LeaseVehicleCopyWith<$Res> {
  __$LeaseVehicleCopyWithImpl(this._self, this._then);

  final _LeaseVehicle _self;
  final $Res Function(_LeaseVehicle) _then;

/// Create a copy of LeaseVehicle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? leaseId = freezed,Object? movementId = freezed,Object? vehicleType = null,Object? registrationNumber = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_LeaseVehicle(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,leaseId: freezed == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String?,movementId: freezed == movementId ? _self.movementId : movementId // ignore: cast_nullable_to_non_nullable
as String?,vehicleType: null == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as String,registrationNumber: null == registrationNumber ? _self.registrationNumber : registrationNumber // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
