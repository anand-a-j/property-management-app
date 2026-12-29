// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lease.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Lease {

 String get id;@JsonKey(name: 'lease_number') String get leaseNumber;@JsonKey(name: 'unit_id') String get unitId;@JsonKey(name: 'resident_id') String get residentId;@JsonKey(name: 'previous_lease_id') String? get previousLeaseId;@JsonKey(name: 'start_date') DateTime get startDate;@JsonKey(name: 'end_date') DateTime get endDate;@JsonKey(name: 'annual_rent') double get annualRent;@JsonKey(name: 'security_deposit') double get securityDeposit;@JsonKey(name: 'payment_frequency') PaymentFrequency get paymentFrequency;@JsonKey(name: 'number_of_cheques') int get numberOfCheques; LeaseStatus get status; String? get description;@JsonKey(name: 'lease_url') String? get leaseUrl;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'deleted_at') DateTime? get deletedAt; Profile? get resident;
/// Create a copy of Lease
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaseCopyWith<Lease> get copyWith => _$LeaseCopyWithImpl<Lease>(this as Lease, _$identity);

  /// Serializes this Lease to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Lease;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Lease&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.leaseNumber, _this.leaseNumber) || other.leaseNumber == _this.leaseNumber)&&(identical(other.unitId, _this.unitId) || other.unitId == _this.unitId)&&(identical(other.residentId, _this.residentId) || other.residentId == _this.residentId)&&(identical(other.previousLeaseId, _this.previousLeaseId) || other.previousLeaseId == _this.previousLeaseId)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.annualRent, _this.annualRent) || other.annualRent == _this.annualRent)&&(identical(other.securityDeposit, _this.securityDeposit) || other.securityDeposit == _this.securityDeposit)&&(identical(other.paymentFrequency, _this.paymentFrequency) || other.paymentFrequency == _this.paymentFrequency)&&(identical(other.numberOfCheques, _this.numberOfCheques) || other.numberOfCheques == _this.numberOfCheques)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.leaseUrl, _this.leaseUrl) || other.leaseUrl == _this.leaseUrl)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.resident, _this.resident) || other.resident == _this.resident));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Lease;
  return Object.hash(runtimeType,_this.id,_this.leaseNumber,_this.unitId,_this.residentId,_this.previousLeaseId,_this.startDate,_this.endDate,_this.annualRent,_this.securityDeposit,_this.paymentFrequency,_this.numberOfCheques,_this.status,_this.description,_this.leaseUrl,_this.createdAt,_this.updatedAt,_this.deletedAt,_this.resident);
}

@override
String toString() {
  final _this = this as Lease;
  return 'Lease(id: ${_this.id}, leaseNumber: ${_this.leaseNumber}, unitId: ${_this.unitId}, residentId: ${_this.residentId}, previousLeaseId: ${_this.previousLeaseId}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, annualRent: ${_this.annualRent}, securityDeposit: ${_this.securityDeposit}, paymentFrequency: ${_this.paymentFrequency}, numberOfCheques: ${_this.numberOfCheques}, status: ${_this.status}, description: ${_this.description}, leaseUrl: ${_this.leaseUrl}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, deletedAt: ${_this.deletedAt}, resident: ${_this.resident})';
}


}

/// @nodoc
abstract mixin class $LeaseCopyWith<$Res>  {
  factory $LeaseCopyWith(Lease value, $Res Function(Lease) _then) = _$LeaseCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'lease_number') String leaseNumber,@JsonKey(name: 'unit_id') String unitId,@JsonKey(name: 'resident_id') String residentId,@JsonKey(name: 'previous_lease_id') String? previousLeaseId,@JsonKey(name: 'start_date') DateTime startDate,@JsonKey(name: 'end_date') DateTime endDate,@JsonKey(name: 'annual_rent') double annualRent,@JsonKey(name: 'security_deposit') double securityDeposit,@JsonKey(name: 'payment_frequency') PaymentFrequency paymentFrequency,@JsonKey(name: 'number_of_cheques') int numberOfCheques, LeaseStatus status, String? description,@JsonKey(name: 'lease_url') String? leaseUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'deleted_at') DateTime? deletedAt, Profile? resident
});


$ProfileCopyWith<$Res>? get resident;

}
/// @nodoc
class _$LeaseCopyWithImpl<$Res>
    implements $LeaseCopyWith<$Res> {
  _$LeaseCopyWithImpl(this._self, this._then);

  final Lease _self;
  final $Res Function(Lease) _then;

/// Create a copy of Lease
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? leaseNumber = null,Object? unitId = null,Object? residentId = null,Object? previousLeaseId = freezed,Object? startDate = null,Object? endDate = null,Object? annualRent = null,Object? securityDeposit = null,Object? paymentFrequency = null,Object? numberOfCheques = null,Object? status = null,Object? description = freezed,Object? leaseUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? deletedAt = freezed,Object? resident = freezed,}) {
  return _then(Lease(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,leaseNumber: null == leaseNumber ? _self.leaseNumber : leaseNumber // ignore: cast_nullable_to_non_nullable
as String,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,residentId: null == residentId ? _self.residentId : residentId // ignore: cast_nullable_to_non_nullable
as String,previousLeaseId: freezed == previousLeaseId ? _self.previousLeaseId : previousLeaseId // ignore: cast_nullable_to_non_nullable
as String?,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,annualRent: null == annualRent ? _self.annualRent : annualRent // ignore: cast_nullable_to_non_nullable
as double,securityDeposit: null == securityDeposit ? _self.securityDeposit : securityDeposit // ignore: cast_nullable_to_non_nullable
as double,paymentFrequency: null == paymentFrequency ? _self.paymentFrequency : paymentFrequency // ignore: cast_nullable_to_non_nullable
as PaymentFrequency,numberOfCheques: null == numberOfCheques ? _self.numberOfCheques : numberOfCheques // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeaseStatus,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,leaseUrl: freezed == leaseUrl ? _self.leaseUrl : leaseUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,resident: freezed == resident ? _self.resident : resident // ignore: cast_nullable_to_non_nullable
as Profile?,
  ));
}
/// Create a copy of Lease
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res>? get resident {
    if (_self.resident == null) {
    return null;
  }

  return $ProfileCopyWith<$Res>(_self.resident!, (value) {
    return _then(_self.copyWith(resident: value));
  });
}
}


/// Adds pattern-matching-related methods to [Lease].
extension LeasePatterns on Lease {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Lease value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Lease() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Lease value)  $default,){
final _that = this;
switch (_that) {
case _Lease():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Lease value)?  $default,){
final _that = this;
switch (_that) {
case _Lease() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'lease_number')  String leaseNumber, @JsonKey(name: 'unit_id')  String unitId, @JsonKey(name: 'resident_id')  String residentId, @JsonKey(name: 'previous_lease_id')  String? previousLeaseId, @JsonKey(name: 'start_date')  DateTime startDate, @JsonKey(name: 'end_date')  DateTime endDate, @JsonKey(name: 'annual_rent')  double annualRent, @JsonKey(name: 'security_deposit')  double securityDeposit, @JsonKey(name: 'payment_frequency')  PaymentFrequency paymentFrequency, @JsonKey(name: 'number_of_cheques')  int numberOfCheques,  LeaseStatus status,  String? description, @JsonKey(name: 'lease_url')  String? leaseUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'deleted_at')  DateTime? deletedAt,  Profile? resident)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Lease() when $default != null:
return $default(_that.id,_that.leaseNumber,_that.unitId,_that.residentId,_that.previousLeaseId,_that.startDate,_that.endDate,_that.annualRent,_that.securityDeposit,_that.paymentFrequency,_that.numberOfCheques,_that.status,_that.description,_that.leaseUrl,_that.createdAt,_that.updatedAt,_that.deletedAt,_that.resident);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'lease_number')  String leaseNumber, @JsonKey(name: 'unit_id')  String unitId, @JsonKey(name: 'resident_id')  String residentId, @JsonKey(name: 'previous_lease_id')  String? previousLeaseId, @JsonKey(name: 'start_date')  DateTime startDate, @JsonKey(name: 'end_date')  DateTime endDate, @JsonKey(name: 'annual_rent')  double annualRent, @JsonKey(name: 'security_deposit')  double securityDeposit, @JsonKey(name: 'payment_frequency')  PaymentFrequency paymentFrequency, @JsonKey(name: 'number_of_cheques')  int numberOfCheques,  LeaseStatus status,  String? description, @JsonKey(name: 'lease_url')  String? leaseUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'deleted_at')  DateTime? deletedAt,  Profile? resident)  $default,) {final _that = this;
switch (_that) {
case _Lease():
return $default(_that.id,_that.leaseNumber,_that.unitId,_that.residentId,_that.previousLeaseId,_that.startDate,_that.endDate,_that.annualRent,_that.securityDeposit,_that.paymentFrequency,_that.numberOfCheques,_that.status,_that.description,_that.leaseUrl,_that.createdAt,_that.updatedAt,_that.deletedAt,_that.resident);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'lease_number')  String leaseNumber, @JsonKey(name: 'unit_id')  String unitId, @JsonKey(name: 'resident_id')  String residentId, @JsonKey(name: 'previous_lease_id')  String? previousLeaseId, @JsonKey(name: 'start_date')  DateTime startDate, @JsonKey(name: 'end_date')  DateTime endDate, @JsonKey(name: 'annual_rent')  double annualRent, @JsonKey(name: 'security_deposit')  double securityDeposit, @JsonKey(name: 'payment_frequency')  PaymentFrequency paymentFrequency, @JsonKey(name: 'number_of_cheques')  int numberOfCheques,  LeaseStatus status,  String? description, @JsonKey(name: 'lease_url')  String? leaseUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'deleted_at')  DateTime? deletedAt,  Profile? resident)?  $default,) {final _that = this;
switch (_that) {
case _Lease() when $default != null:
return $default(_that.id,_that.leaseNumber,_that.unitId,_that.residentId,_that.previousLeaseId,_that.startDate,_that.endDate,_that.annualRent,_that.securityDeposit,_that.paymentFrequency,_that.numberOfCheques,_that.status,_that.description,_that.leaseUrl,_that.createdAt,_that.updatedAt,_that.deletedAt,_that.resident);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Lease implements Lease {
  const _Lease({required this.id, @JsonKey(name: 'lease_number') required this.leaseNumber, @JsonKey(name: 'unit_id') required this.unitId, @JsonKey(name: 'resident_id') required this.residentId, @JsonKey(name: 'previous_lease_id') this.previousLeaseId, @JsonKey(name: 'start_date') required this.startDate, @JsonKey(name: 'end_date') required this.endDate, @JsonKey(name: 'annual_rent') required this.annualRent, @JsonKey(name: 'security_deposit') this.securityDeposit = 0, @JsonKey(name: 'payment_frequency') required this.paymentFrequency, @JsonKey(name: 'number_of_cheques') this.numberOfCheques = 1, this.status = LeaseStatus.draft, this.description, @JsonKey(name: 'lease_url') this.leaseUrl, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'deleted_at') this.deletedAt, this.resident});
  factory _Lease.fromJson(Map<String, dynamic> json) => _$LeaseFromJson(json);

@override final  String id;
@override@JsonKey(name: 'lease_number') final  String leaseNumber;
@override@JsonKey(name: 'unit_id') final  String unitId;
@override@JsonKey(name: 'resident_id') final  String residentId;
@override@JsonKey(name: 'previous_lease_id') final  String? previousLeaseId;
@override@JsonKey(name: 'start_date') final  DateTime startDate;
@override@JsonKey(name: 'end_date') final  DateTime endDate;
@override@JsonKey(name: 'annual_rent') final  double annualRent;
@override@JsonKey(name: 'security_deposit') final  double securityDeposit;
@override@JsonKey(name: 'payment_frequency') final  PaymentFrequency paymentFrequency;
@override@JsonKey(name: 'number_of_cheques') final  int numberOfCheques;
@override@JsonKey() final  LeaseStatus status;
@override final  String? description;
@override@JsonKey(name: 'lease_url') final  String? leaseUrl;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;
@override final  Profile? resident;

/// Create a copy of Lease
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaseCopyWith<_Lease> get copyWith => __$LeaseCopyWithImpl<_Lease>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Lease&&(identical(other.id, id) || other.id == id)&&(identical(other.leaseNumber, leaseNumber) || other.leaseNumber == leaseNumber)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.residentId, residentId) || other.residentId == residentId)&&(identical(other.previousLeaseId, previousLeaseId) || other.previousLeaseId == previousLeaseId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.annualRent, annualRent) || other.annualRent == annualRent)&&(identical(other.securityDeposit, securityDeposit) || other.securityDeposit == securityDeposit)&&(identical(other.paymentFrequency, paymentFrequency) || other.paymentFrequency == paymentFrequency)&&(identical(other.numberOfCheques, numberOfCheques) || other.numberOfCheques == numberOfCheques)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description)&&(identical(other.leaseUrl, leaseUrl) || other.leaseUrl == leaseUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.resident, resident) || other.resident == resident));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,leaseNumber,unitId,residentId,previousLeaseId,startDate,endDate,annualRent,securityDeposit,paymentFrequency,numberOfCheques,status,description,leaseUrl,createdAt,updatedAt,deletedAt,resident);
}

@override
String toString() {
    return 'Lease(id: $id, leaseNumber: $leaseNumber, unitId: $unitId, residentId: $residentId, previousLeaseId: $previousLeaseId, startDate: $startDate, endDate: $endDate, annualRent: $annualRent, securityDeposit: $securityDeposit, paymentFrequency: $paymentFrequency, numberOfCheques: $numberOfCheques, status: $status, description: $description, leaseUrl: $leaseUrl, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt, resident: $resident)';
}


}

/// @nodoc
abstract mixin class _$LeaseCopyWith<$Res> implements $LeaseCopyWith<$Res> {
  factory _$LeaseCopyWith(_Lease value, $Res Function(_Lease) _then) = __$LeaseCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'lease_number') String leaseNumber,@JsonKey(name: 'unit_id') String unitId,@JsonKey(name: 'resident_id') String residentId,@JsonKey(name: 'previous_lease_id') String? previousLeaseId,@JsonKey(name: 'start_date') DateTime startDate,@JsonKey(name: 'end_date') DateTime endDate,@JsonKey(name: 'annual_rent') double annualRent,@JsonKey(name: 'security_deposit') double securityDeposit,@JsonKey(name: 'payment_frequency') PaymentFrequency paymentFrequency,@JsonKey(name: 'number_of_cheques') int numberOfCheques, LeaseStatus status, String? description,@JsonKey(name: 'lease_url') String? leaseUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'deleted_at') DateTime? deletedAt, Profile? resident
});


@override $ProfileCopyWith<$Res>? get resident;

}
/// @nodoc
class __$LeaseCopyWithImpl<$Res>
    implements _$LeaseCopyWith<$Res> {
  __$LeaseCopyWithImpl(this._self, this._then);

  final _Lease _self;
  final $Res Function(_Lease) _then;

/// Create a copy of Lease
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? leaseNumber = null,Object? unitId = null,Object? residentId = null,Object? previousLeaseId = freezed,Object? startDate = null,Object? endDate = null,Object? annualRent = null,Object? securityDeposit = null,Object? paymentFrequency = null,Object? numberOfCheques = null,Object? status = null,Object? description = freezed,Object? leaseUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? deletedAt = freezed,Object? resident = freezed,}) {
  return _then(_Lease(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,leaseNumber: null == leaseNumber ? _self.leaseNumber : leaseNumber // ignore: cast_nullable_to_non_nullable
as String,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,residentId: null == residentId ? _self.residentId : residentId // ignore: cast_nullable_to_non_nullable
as String,previousLeaseId: freezed == previousLeaseId ? _self.previousLeaseId : previousLeaseId // ignore: cast_nullable_to_non_nullable
as String?,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,annualRent: null == annualRent ? _self.annualRent : annualRent // ignore: cast_nullable_to_non_nullable
as double,securityDeposit: null == securityDeposit ? _self.securityDeposit : securityDeposit // ignore: cast_nullable_to_non_nullable
as double,paymentFrequency: null == paymentFrequency ? _self.paymentFrequency : paymentFrequency // ignore: cast_nullable_to_non_nullable
as PaymentFrequency,numberOfCheques: null == numberOfCheques ? _self.numberOfCheques : numberOfCheques // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeaseStatus,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,leaseUrl: freezed == leaseUrl ? _self.leaseUrl : leaseUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,resident: freezed == resident ? _self.resident : resident // ignore: cast_nullable_to_non_nullable
as Profile?,
  ));
}

/// Create a copy of Lease
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res>? get resident {
    if (_self.resident == null) {
    return null;
  }

  return $ProfileCopyWith<$Res>(_self.resident!, (value) {
    return _then(_self.copyWith(resident: value));
  });
}
}

// dart format on
