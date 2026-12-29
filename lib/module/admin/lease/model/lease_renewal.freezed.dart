// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lease_renewal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaseRenewal {

 String get id;@JsonKey(name: 'org_id') String get orgId;@JsonKey(name: 'current_lease_id') String get currentLeaseId;@JsonKey(name: 'new_lease_id') String? get newLeaseId;@JsonKey(name: 'unit_id') String get unitId;@JsonKey(name: 'resident_id') String get residentId; LeaseRenewalStatus get status;@JsonKey(name: 'current_rent') double get currentRent;@JsonKey(name: 'proposed_rent') double get proposedRent;@JsonKey(name: 'proposal_sent_at') DateTime get proposalSentAt;@JsonKey(name: 'proposal_notes') String? get proposalNotes;@JsonKey(name: 'confirmation_deadline') DateTime get confirmationDeadline;@JsonKey(name: 'tenant_decision') String? get tenantDecision;@JsonKey(name: 'tenant_decided_at') DateTime? get tenantDecidedAt;@JsonKey(name: 'terms_accepted_at') DateTime? get termsAcceptedAt;@JsonKey(name: 'payment_terms_accepted_at') DateTime? get paymentTermsAcceptedAt;@JsonKey(name: 'rules_accepted_at') DateTime? get rulesAcceptedAt;@JsonKey(name: 'cheque_number') String? get chequeNumber;@JsonKey(name: 'cheque_bank_name') String? get chequeBankName;@JsonKey(name: 'cheque_date') DateTime? get chequeDate;@JsonKey(name: 'cheque_amount') double? get chequeAmount;@JsonKey(name: 'cheque_copy_path') String? get chequeCopyPath;@JsonKey(name: 'cheque_submitted_at') DateTime? get chequeSubmittedAt;@JsonKey(name: 'created_by') String? get createdBy;@JsonKey(name: 'completed_at') DateTime? get completedAt;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'current_lease') Lease? get currentLease;@JsonKey(name: 'new_lease') Lease? get newLease;
/// Create a copy of LeaseRenewal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaseRenewalCopyWith<LeaseRenewal> get copyWith => _$LeaseRenewalCopyWithImpl<LeaseRenewal>(this as LeaseRenewal, _$identity);

  /// Serializes this LeaseRenewal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaseRenewal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaseRenewal&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.currentLeaseId, _this.currentLeaseId) || other.currentLeaseId == _this.currentLeaseId)&&(identical(other.newLeaseId, _this.newLeaseId) || other.newLeaseId == _this.newLeaseId)&&(identical(other.unitId, _this.unitId) || other.unitId == _this.unitId)&&(identical(other.residentId, _this.residentId) || other.residentId == _this.residentId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.currentRent, _this.currentRent) || other.currentRent == _this.currentRent)&&(identical(other.proposedRent, _this.proposedRent) || other.proposedRent == _this.proposedRent)&&(identical(other.proposalSentAt, _this.proposalSentAt) || other.proposalSentAt == _this.proposalSentAt)&&(identical(other.proposalNotes, _this.proposalNotes) || other.proposalNotes == _this.proposalNotes)&&(identical(other.confirmationDeadline, _this.confirmationDeadline) || other.confirmationDeadline == _this.confirmationDeadline)&&(identical(other.tenantDecision, _this.tenantDecision) || other.tenantDecision == _this.tenantDecision)&&(identical(other.tenantDecidedAt, _this.tenantDecidedAt) || other.tenantDecidedAt == _this.tenantDecidedAt)&&(identical(other.termsAcceptedAt, _this.termsAcceptedAt) || other.termsAcceptedAt == _this.termsAcceptedAt)&&(identical(other.paymentTermsAcceptedAt, _this.paymentTermsAcceptedAt) || other.paymentTermsAcceptedAt == _this.paymentTermsAcceptedAt)&&(identical(other.rulesAcceptedAt, _this.rulesAcceptedAt) || other.rulesAcceptedAt == _this.rulesAcceptedAt)&&(identical(other.chequeNumber, _this.chequeNumber) || other.chequeNumber == _this.chequeNumber)&&(identical(other.chequeBankName, _this.chequeBankName) || other.chequeBankName == _this.chequeBankName)&&(identical(other.chequeDate, _this.chequeDate) || other.chequeDate == _this.chequeDate)&&(identical(other.chequeAmount, _this.chequeAmount) || other.chequeAmount == _this.chequeAmount)&&(identical(other.chequeCopyPath, _this.chequeCopyPath) || other.chequeCopyPath == _this.chequeCopyPath)&&(identical(other.chequeSubmittedAt, _this.chequeSubmittedAt) || other.chequeSubmittedAt == _this.chequeSubmittedAt)&&(identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.currentLease, _this.currentLease) || other.currentLease == _this.currentLease)&&(identical(other.newLease, _this.newLease) || other.newLease == _this.newLease));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaseRenewal;
  return Object.hashAll([runtimeType,_this.id,_this.orgId,_this.currentLeaseId,_this.newLeaseId,_this.unitId,_this.residentId,_this.status,_this.currentRent,_this.proposedRent,_this.proposalSentAt,_this.proposalNotes,_this.confirmationDeadline,_this.tenantDecision,_this.tenantDecidedAt,_this.termsAcceptedAt,_this.paymentTermsAcceptedAt,_this.rulesAcceptedAt,_this.chequeNumber,_this.chequeBankName,_this.chequeDate,_this.chequeAmount,_this.chequeCopyPath,_this.chequeSubmittedAt,_this.createdBy,_this.completedAt,_this.createdAt,_this.updatedAt,_this.currentLease,_this.newLease]);
}

@override
String toString() {
  final _this = this as LeaseRenewal;
  return 'LeaseRenewal(id: ${_this.id}, orgId: ${_this.orgId}, currentLeaseId: ${_this.currentLeaseId}, newLeaseId: ${_this.newLeaseId}, unitId: ${_this.unitId}, residentId: ${_this.residentId}, status: ${_this.status}, currentRent: ${_this.currentRent}, proposedRent: ${_this.proposedRent}, proposalSentAt: ${_this.proposalSentAt}, proposalNotes: ${_this.proposalNotes}, confirmationDeadline: ${_this.confirmationDeadline}, tenantDecision: ${_this.tenantDecision}, tenantDecidedAt: ${_this.tenantDecidedAt}, termsAcceptedAt: ${_this.termsAcceptedAt}, paymentTermsAcceptedAt: ${_this.paymentTermsAcceptedAt}, rulesAcceptedAt: ${_this.rulesAcceptedAt}, chequeNumber: ${_this.chequeNumber}, chequeBankName: ${_this.chequeBankName}, chequeDate: ${_this.chequeDate}, chequeAmount: ${_this.chequeAmount}, chequeCopyPath: ${_this.chequeCopyPath}, chequeSubmittedAt: ${_this.chequeSubmittedAt}, createdBy: ${_this.createdBy}, completedAt: ${_this.completedAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, currentLease: ${_this.currentLease}, newLease: ${_this.newLease})';
}


}

/// @nodoc
abstract mixin class $LeaseRenewalCopyWith<$Res>  {
  factory $LeaseRenewalCopyWith(LeaseRenewal value, $Res Function(LeaseRenewal) _then) = _$LeaseRenewalCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'org_id') String orgId,@JsonKey(name: 'current_lease_id') String currentLeaseId,@JsonKey(name: 'new_lease_id') String? newLeaseId,@JsonKey(name: 'unit_id') String unitId,@JsonKey(name: 'resident_id') String residentId, LeaseRenewalStatus status,@JsonKey(name: 'current_rent') double currentRent,@JsonKey(name: 'proposed_rent') double proposedRent,@JsonKey(name: 'proposal_sent_at') DateTime proposalSentAt,@JsonKey(name: 'proposal_notes') String? proposalNotes,@JsonKey(name: 'confirmation_deadline') DateTime confirmationDeadline,@JsonKey(name: 'tenant_decision') String? tenantDecision,@JsonKey(name: 'tenant_decided_at') DateTime? tenantDecidedAt,@JsonKey(name: 'terms_accepted_at') DateTime? termsAcceptedAt,@JsonKey(name: 'payment_terms_accepted_at') DateTime? paymentTermsAcceptedAt,@JsonKey(name: 'rules_accepted_at') DateTime? rulesAcceptedAt,@JsonKey(name: 'cheque_number') String? chequeNumber,@JsonKey(name: 'cheque_bank_name') String? chequeBankName,@JsonKey(name: 'cheque_date') DateTime? chequeDate,@JsonKey(name: 'cheque_amount') double? chequeAmount,@JsonKey(name: 'cheque_copy_path') String? chequeCopyPath,@JsonKey(name: 'cheque_submitted_at') DateTime? chequeSubmittedAt,@JsonKey(name: 'created_by') String? createdBy,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'current_lease') Lease? currentLease,@JsonKey(name: 'new_lease') Lease? newLease
});


$LeaseCopyWith<$Res>? get currentLease;$LeaseCopyWith<$Res>? get newLease;

}
/// @nodoc
class _$LeaseRenewalCopyWithImpl<$Res>
    implements $LeaseRenewalCopyWith<$Res> {
  _$LeaseRenewalCopyWithImpl(this._self, this._then);

  final LeaseRenewal _self;
  final $Res Function(LeaseRenewal) _then;

/// Create a copy of LeaseRenewal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? orgId = null,Object? currentLeaseId = null,Object? newLeaseId = freezed,Object? unitId = null,Object? residentId = null,Object? status = null,Object? currentRent = null,Object? proposedRent = null,Object? proposalSentAt = null,Object? proposalNotes = freezed,Object? confirmationDeadline = null,Object? tenantDecision = freezed,Object? tenantDecidedAt = freezed,Object? termsAcceptedAt = freezed,Object? paymentTermsAcceptedAt = freezed,Object? rulesAcceptedAt = freezed,Object? chequeNumber = freezed,Object? chequeBankName = freezed,Object? chequeDate = freezed,Object? chequeAmount = freezed,Object? chequeCopyPath = freezed,Object? chequeSubmittedAt = freezed,Object? createdBy = freezed,Object? completedAt = freezed,Object? createdAt = null,Object? updatedAt = null,Object? currentLease = freezed,Object? newLease = freezed,}) {
  return _then(LeaseRenewal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as String,currentLeaseId: null == currentLeaseId ? _self.currentLeaseId : currentLeaseId // ignore: cast_nullable_to_non_nullable
as String,newLeaseId: freezed == newLeaseId ? _self.newLeaseId : newLeaseId // ignore: cast_nullable_to_non_nullable
as String?,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,residentId: null == residentId ? _self.residentId : residentId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeaseRenewalStatus,currentRent: null == currentRent ? _self.currentRent : currentRent // ignore: cast_nullable_to_non_nullable
as double,proposedRent: null == proposedRent ? _self.proposedRent : proposedRent // ignore: cast_nullable_to_non_nullable
as double,proposalSentAt: null == proposalSentAt ? _self.proposalSentAt : proposalSentAt // ignore: cast_nullable_to_non_nullable
as DateTime,proposalNotes: freezed == proposalNotes ? _self.proposalNotes : proposalNotes // ignore: cast_nullable_to_non_nullable
as String?,confirmationDeadline: null == confirmationDeadline ? _self.confirmationDeadline : confirmationDeadline // ignore: cast_nullable_to_non_nullable
as DateTime,tenantDecision: freezed == tenantDecision ? _self.tenantDecision : tenantDecision // ignore: cast_nullable_to_non_nullable
as String?,tenantDecidedAt: freezed == tenantDecidedAt ? _self.tenantDecidedAt : tenantDecidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,termsAcceptedAt: freezed == termsAcceptedAt ? _self.termsAcceptedAt : termsAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,paymentTermsAcceptedAt: freezed == paymentTermsAcceptedAt ? _self.paymentTermsAcceptedAt : paymentTermsAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rulesAcceptedAt: freezed == rulesAcceptedAt ? _self.rulesAcceptedAt : rulesAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,chequeNumber: freezed == chequeNumber ? _self.chequeNumber : chequeNumber // ignore: cast_nullable_to_non_nullable
as String?,chequeBankName: freezed == chequeBankName ? _self.chequeBankName : chequeBankName // ignore: cast_nullable_to_non_nullable
as String?,chequeDate: freezed == chequeDate ? _self.chequeDate : chequeDate // ignore: cast_nullable_to_non_nullable
as DateTime?,chequeAmount: freezed == chequeAmount ? _self.chequeAmount : chequeAmount // ignore: cast_nullable_to_non_nullable
as double?,chequeCopyPath: freezed == chequeCopyPath ? _self.chequeCopyPath : chequeCopyPath // ignore: cast_nullable_to_non_nullable
as String?,chequeSubmittedAt: freezed == chequeSubmittedAt ? _self.chequeSubmittedAt : chequeSubmittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,currentLease: freezed == currentLease ? _self.currentLease : currentLease // ignore: cast_nullable_to_non_nullable
as Lease?,newLease: freezed == newLease ? _self.newLease : newLease // ignore: cast_nullable_to_non_nullable
as Lease?,
  ));
}
/// Create a copy of LeaseRenewal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaseCopyWith<$Res>? get currentLease {
    if (_self.currentLease == null) {
    return null;
  }

  return $LeaseCopyWith<$Res>(_self.currentLease!, (value) {
    return _then(_self.copyWith(currentLease: value));
  });
}/// Create a copy of LeaseRenewal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaseCopyWith<$Res>? get newLease {
    if (_self.newLease == null) {
    return null;
  }

  return $LeaseCopyWith<$Res>(_self.newLease!, (value) {
    return _then(_self.copyWith(newLease: value));
  });
}
}


/// Adds pattern-matching-related methods to [LeaseRenewal].
extension LeaseRenewalPatterns on LeaseRenewal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaseRenewal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaseRenewal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaseRenewal value)  $default,){
final _that = this;
switch (_that) {
case _LeaseRenewal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaseRenewal value)?  $default,){
final _that = this;
switch (_that) {
case _LeaseRenewal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'org_id')  String orgId, @JsonKey(name: 'current_lease_id')  String currentLeaseId, @JsonKey(name: 'new_lease_id')  String? newLeaseId, @JsonKey(name: 'unit_id')  String unitId, @JsonKey(name: 'resident_id')  String residentId,  LeaseRenewalStatus status, @JsonKey(name: 'current_rent')  double currentRent, @JsonKey(name: 'proposed_rent')  double proposedRent, @JsonKey(name: 'proposal_sent_at')  DateTime proposalSentAt, @JsonKey(name: 'proposal_notes')  String? proposalNotes, @JsonKey(name: 'confirmation_deadline')  DateTime confirmationDeadline, @JsonKey(name: 'tenant_decision')  String? tenantDecision, @JsonKey(name: 'tenant_decided_at')  DateTime? tenantDecidedAt, @JsonKey(name: 'terms_accepted_at')  DateTime? termsAcceptedAt, @JsonKey(name: 'payment_terms_accepted_at')  DateTime? paymentTermsAcceptedAt, @JsonKey(name: 'rules_accepted_at')  DateTime? rulesAcceptedAt, @JsonKey(name: 'cheque_number')  String? chequeNumber, @JsonKey(name: 'cheque_bank_name')  String? chequeBankName, @JsonKey(name: 'cheque_date')  DateTime? chequeDate, @JsonKey(name: 'cheque_amount')  double? chequeAmount, @JsonKey(name: 'cheque_copy_path')  String? chequeCopyPath, @JsonKey(name: 'cheque_submitted_at')  DateTime? chequeSubmittedAt, @JsonKey(name: 'created_by')  String? createdBy, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'current_lease')  Lease? currentLease, @JsonKey(name: 'new_lease')  Lease? newLease)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaseRenewal() when $default != null:
return $default(_that.id,_that.orgId,_that.currentLeaseId,_that.newLeaseId,_that.unitId,_that.residentId,_that.status,_that.currentRent,_that.proposedRent,_that.proposalSentAt,_that.proposalNotes,_that.confirmationDeadline,_that.tenantDecision,_that.tenantDecidedAt,_that.termsAcceptedAt,_that.paymentTermsAcceptedAt,_that.rulesAcceptedAt,_that.chequeNumber,_that.chequeBankName,_that.chequeDate,_that.chequeAmount,_that.chequeCopyPath,_that.chequeSubmittedAt,_that.createdBy,_that.completedAt,_that.createdAt,_that.updatedAt,_that.currentLease,_that.newLease);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'org_id')  String orgId, @JsonKey(name: 'current_lease_id')  String currentLeaseId, @JsonKey(name: 'new_lease_id')  String? newLeaseId, @JsonKey(name: 'unit_id')  String unitId, @JsonKey(name: 'resident_id')  String residentId,  LeaseRenewalStatus status, @JsonKey(name: 'current_rent')  double currentRent, @JsonKey(name: 'proposed_rent')  double proposedRent, @JsonKey(name: 'proposal_sent_at')  DateTime proposalSentAt, @JsonKey(name: 'proposal_notes')  String? proposalNotes, @JsonKey(name: 'confirmation_deadline')  DateTime confirmationDeadline, @JsonKey(name: 'tenant_decision')  String? tenantDecision, @JsonKey(name: 'tenant_decided_at')  DateTime? tenantDecidedAt, @JsonKey(name: 'terms_accepted_at')  DateTime? termsAcceptedAt, @JsonKey(name: 'payment_terms_accepted_at')  DateTime? paymentTermsAcceptedAt, @JsonKey(name: 'rules_accepted_at')  DateTime? rulesAcceptedAt, @JsonKey(name: 'cheque_number')  String? chequeNumber, @JsonKey(name: 'cheque_bank_name')  String? chequeBankName, @JsonKey(name: 'cheque_date')  DateTime? chequeDate, @JsonKey(name: 'cheque_amount')  double? chequeAmount, @JsonKey(name: 'cheque_copy_path')  String? chequeCopyPath, @JsonKey(name: 'cheque_submitted_at')  DateTime? chequeSubmittedAt, @JsonKey(name: 'created_by')  String? createdBy, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'current_lease')  Lease? currentLease, @JsonKey(name: 'new_lease')  Lease? newLease)  $default,) {final _that = this;
switch (_that) {
case _LeaseRenewal():
return $default(_that.id,_that.orgId,_that.currentLeaseId,_that.newLeaseId,_that.unitId,_that.residentId,_that.status,_that.currentRent,_that.proposedRent,_that.proposalSentAt,_that.proposalNotes,_that.confirmationDeadline,_that.tenantDecision,_that.tenantDecidedAt,_that.termsAcceptedAt,_that.paymentTermsAcceptedAt,_that.rulesAcceptedAt,_that.chequeNumber,_that.chequeBankName,_that.chequeDate,_that.chequeAmount,_that.chequeCopyPath,_that.chequeSubmittedAt,_that.createdBy,_that.completedAt,_that.createdAt,_that.updatedAt,_that.currentLease,_that.newLease);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'org_id')  String orgId, @JsonKey(name: 'current_lease_id')  String currentLeaseId, @JsonKey(name: 'new_lease_id')  String? newLeaseId, @JsonKey(name: 'unit_id')  String unitId, @JsonKey(name: 'resident_id')  String residentId,  LeaseRenewalStatus status, @JsonKey(name: 'current_rent')  double currentRent, @JsonKey(name: 'proposed_rent')  double proposedRent, @JsonKey(name: 'proposal_sent_at')  DateTime proposalSentAt, @JsonKey(name: 'proposal_notes')  String? proposalNotes, @JsonKey(name: 'confirmation_deadline')  DateTime confirmationDeadline, @JsonKey(name: 'tenant_decision')  String? tenantDecision, @JsonKey(name: 'tenant_decided_at')  DateTime? tenantDecidedAt, @JsonKey(name: 'terms_accepted_at')  DateTime? termsAcceptedAt, @JsonKey(name: 'payment_terms_accepted_at')  DateTime? paymentTermsAcceptedAt, @JsonKey(name: 'rules_accepted_at')  DateTime? rulesAcceptedAt, @JsonKey(name: 'cheque_number')  String? chequeNumber, @JsonKey(name: 'cheque_bank_name')  String? chequeBankName, @JsonKey(name: 'cheque_date')  DateTime? chequeDate, @JsonKey(name: 'cheque_amount')  double? chequeAmount, @JsonKey(name: 'cheque_copy_path')  String? chequeCopyPath, @JsonKey(name: 'cheque_submitted_at')  DateTime? chequeSubmittedAt, @JsonKey(name: 'created_by')  String? createdBy, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'current_lease')  Lease? currentLease, @JsonKey(name: 'new_lease')  Lease? newLease)?  $default,) {final _that = this;
switch (_that) {
case _LeaseRenewal() when $default != null:
return $default(_that.id,_that.orgId,_that.currentLeaseId,_that.newLeaseId,_that.unitId,_that.residentId,_that.status,_that.currentRent,_that.proposedRent,_that.proposalSentAt,_that.proposalNotes,_that.confirmationDeadline,_that.tenantDecision,_that.tenantDecidedAt,_that.termsAcceptedAt,_that.paymentTermsAcceptedAt,_that.rulesAcceptedAt,_that.chequeNumber,_that.chequeBankName,_that.chequeDate,_that.chequeAmount,_that.chequeCopyPath,_that.chequeSubmittedAt,_that.createdBy,_that.completedAt,_that.createdAt,_that.updatedAt,_that.currentLease,_that.newLease);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _LeaseRenewal implements LeaseRenewal {
  const _LeaseRenewal({required this.id, @JsonKey(name: 'org_id') required this.orgId, @JsonKey(name: 'current_lease_id') required this.currentLeaseId, @JsonKey(name: 'new_lease_id') this.newLeaseId, @JsonKey(name: 'unit_id') required this.unitId, @JsonKey(name: 'resident_id') required this.residentId, this.status = LeaseRenewalStatus.proposalSent, @JsonKey(name: 'current_rent') required this.currentRent, @JsonKey(name: 'proposed_rent') required this.proposedRent, @JsonKey(name: 'proposal_sent_at') required this.proposalSentAt, @JsonKey(name: 'proposal_notes') this.proposalNotes, @JsonKey(name: 'confirmation_deadline') required this.confirmationDeadline, @JsonKey(name: 'tenant_decision') this.tenantDecision, @JsonKey(name: 'tenant_decided_at') this.tenantDecidedAt, @JsonKey(name: 'terms_accepted_at') this.termsAcceptedAt, @JsonKey(name: 'payment_terms_accepted_at') this.paymentTermsAcceptedAt, @JsonKey(name: 'rules_accepted_at') this.rulesAcceptedAt, @JsonKey(name: 'cheque_number') this.chequeNumber, @JsonKey(name: 'cheque_bank_name') this.chequeBankName, @JsonKey(name: 'cheque_date') this.chequeDate, @JsonKey(name: 'cheque_amount') this.chequeAmount, @JsonKey(name: 'cheque_copy_path') this.chequeCopyPath, @JsonKey(name: 'cheque_submitted_at') this.chequeSubmittedAt, @JsonKey(name: 'created_by') this.createdBy, @JsonKey(name: 'completed_at') this.completedAt, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'current_lease') this.currentLease, @JsonKey(name: 'new_lease') this.newLease});
  factory _LeaseRenewal.fromJson(Map<String, dynamic> json) => _$LeaseRenewalFromJson(json);

@override final  String id;
@override@JsonKey(name: 'org_id') final  String orgId;
@override@JsonKey(name: 'current_lease_id') final  String currentLeaseId;
@override@JsonKey(name: 'new_lease_id') final  String? newLeaseId;
@override@JsonKey(name: 'unit_id') final  String unitId;
@override@JsonKey(name: 'resident_id') final  String residentId;
@override@JsonKey() final  LeaseRenewalStatus status;
@override@JsonKey(name: 'current_rent') final  double currentRent;
@override@JsonKey(name: 'proposed_rent') final  double proposedRent;
@override@JsonKey(name: 'proposal_sent_at') final  DateTime proposalSentAt;
@override@JsonKey(name: 'proposal_notes') final  String? proposalNotes;
@override@JsonKey(name: 'confirmation_deadline') final  DateTime confirmationDeadline;
@override@JsonKey(name: 'tenant_decision') final  String? tenantDecision;
@override@JsonKey(name: 'tenant_decided_at') final  DateTime? tenantDecidedAt;
@override@JsonKey(name: 'terms_accepted_at') final  DateTime? termsAcceptedAt;
@override@JsonKey(name: 'payment_terms_accepted_at') final  DateTime? paymentTermsAcceptedAt;
@override@JsonKey(name: 'rules_accepted_at') final  DateTime? rulesAcceptedAt;
@override@JsonKey(name: 'cheque_number') final  String? chequeNumber;
@override@JsonKey(name: 'cheque_bank_name') final  String? chequeBankName;
@override@JsonKey(name: 'cheque_date') final  DateTime? chequeDate;
@override@JsonKey(name: 'cheque_amount') final  double? chequeAmount;
@override@JsonKey(name: 'cheque_copy_path') final  String? chequeCopyPath;
@override@JsonKey(name: 'cheque_submitted_at') final  DateTime? chequeSubmittedAt;
@override@JsonKey(name: 'created_by') final  String? createdBy;
@override@JsonKey(name: 'completed_at') final  DateTime? completedAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'current_lease') final  Lease? currentLease;
@override@JsonKey(name: 'new_lease') final  Lease? newLease;

/// Create a copy of LeaseRenewal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaseRenewalCopyWith<_LeaseRenewal> get copyWith => __$LeaseRenewalCopyWithImpl<_LeaseRenewal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaseRenewalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaseRenewal&&(identical(other.id, id) || other.id == id)&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.currentLeaseId, currentLeaseId) || other.currentLeaseId == currentLeaseId)&&(identical(other.newLeaseId, newLeaseId) || other.newLeaseId == newLeaseId)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.residentId, residentId) || other.residentId == residentId)&&(identical(other.status, status) || other.status == status)&&(identical(other.currentRent, currentRent) || other.currentRent == currentRent)&&(identical(other.proposedRent, proposedRent) || other.proposedRent == proposedRent)&&(identical(other.proposalSentAt, proposalSentAt) || other.proposalSentAt == proposalSentAt)&&(identical(other.proposalNotes, proposalNotes) || other.proposalNotes == proposalNotes)&&(identical(other.confirmationDeadline, confirmationDeadline) || other.confirmationDeadline == confirmationDeadline)&&(identical(other.tenantDecision, tenantDecision) || other.tenantDecision == tenantDecision)&&(identical(other.tenantDecidedAt, tenantDecidedAt) || other.tenantDecidedAt == tenantDecidedAt)&&(identical(other.termsAcceptedAt, termsAcceptedAt) || other.termsAcceptedAt == termsAcceptedAt)&&(identical(other.paymentTermsAcceptedAt, paymentTermsAcceptedAt) || other.paymentTermsAcceptedAt == paymentTermsAcceptedAt)&&(identical(other.rulesAcceptedAt, rulesAcceptedAt) || other.rulesAcceptedAt == rulesAcceptedAt)&&(identical(other.chequeNumber, chequeNumber) || other.chequeNumber == chequeNumber)&&(identical(other.chequeBankName, chequeBankName) || other.chequeBankName == chequeBankName)&&(identical(other.chequeDate, chequeDate) || other.chequeDate == chequeDate)&&(identical(other.chequeAmount, chequeAmount) || other.chequeAmount == chequeAmount)&&(identical(other.chequeCopyPath, chequeCopyPath) || other.chequeCopyPath == chequeCopyPath)&&(identical(other.chequeSubmittedAt, chequeSubmittedAt) || other.chequeSubmittedAt == chequeSubmittedAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.currentLease, currentLease) || other.currentLease == currentLease)&&(identical(other.newLease, newLease) || other.newLease == newLease));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,orgId,currentLeaseId,newLeaseId,unitId,residentId,status,currentRent,proposedRent,proposalSentAt,proposalNotes,confirmationDeadline,tenantDecision,tenantDecidedAt,termsAcceptedAt,paymentTermsAcceptedAt,rulesAcceptedAt,chequeNumber,chequeBankName,chequeDate,chequeAmount,chequeCopyPath,chequeSubmittedAt,createdBy,completedAt,createdAt,updatedAt,currentLease,newLease]);
}

@override
String toString() {
    return 'LeaseRenewal(id: $id, orgId: $orgId, currentLeaseId: $currentLeaseId, newLeaseId: $newLeaseId, unitId: $unitId, residentId: $residentId, status: $status, currentRent: $currentRent, proposedRent: $proposedRent, proposalSentAt: $proposalSentAt, proposalNotes: $proposalNotes, confirmationDeadline: $confirmationDeadline, tenantDecision: $tenantDecision, tenantDecidedAt: $tenantDecidedAt, termsAcceptedAt: $termsAcceptedAt, paymentTermsAcceptedAt: $paymentTermsAcceptedAt, rulesAcceptedAt: $rulesAcceptedAt, chequeNumber: $chequeNumber, chequeBankName: $chequeBankName, chequeDate: $chequeDate, chequeAmount: $chequeAmount, chequeCopyPath: $chequeCopyPath, chequeSubmittedAt: $chequeSubmittedAt, createdBy: $createdBy, completedAt: $completedAt, createdAt: $createdAt, updatedAt: $updatedAt, currentLease: $currentLease, newLease: $newLease)';
}


}

/// @nodoc
abstract mixin class _$LeaseRenewalCopyWith<$Res> implements $LeaseRenewalCopyWith<$Res> {
  factory _$LeaseRenewalCopyWith(_LeaseRenewal value, $Res Function(_LeaseRenewal) _then) = __$LeaseRenewalCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'org_id') String orgId,@JsonKey(name: 'current_lease_id') String currentLeaseId,@JsonKey(name: 'new_lease_id') String? newLeaseId,@JsonKey(name: 'unit_id') String unitId,@JsonKey(name: 'resident_id') String residentId, LeaseRenewalStatus status,@JsonKey(name: 'current_rent') double currentRent,@JsonKey(name: 'proposed_rent') double proposedRent,@JsonKey(name: 'proposal_sent_at') DateTime proposalSentAt,@JsonKey(name: 'proposal_notes') String? proposalNotes,@JsonKey(name: 'confirmation_deadline') DateTime confirmationDeadline,@JsonKey(name: 'tenant_decision') String? tenantDecision,@JsonKey(name: 'tenant_decided_at') DateTime? tenantDecidedAt,@JsonKey(name: 'terms_accepted_at') DateTime? termsAcceptedAt,@JsonKey(name: 'payment_terms_accepted_at') DateTime? paymentTermsAcceptedAt,@JsonKey(name: 'rules_accepted_at') DateTime? rulesAcceptedAt,@JsonKey(name: 'cheque_number') String? chequeNumber,@JsonKey(name: 'cheque_bank_name') String? chequeBankName,@JsonKey(name: 'cheque_date') DateTime? chequeDate,@JsonKey(name: 'cheque_amount') double? chequeAmount,@JsonKey(name: 'cheque_copy_path') String? chequeCopyPath,@JsonKey(name: 'cheque_submitted_at') DateTime? chequeSubmittedAt,@JsonKey(name: 'created_by') String? createdBy,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'current_lease') Lease? currentLease,@JsonKey(name: 'new_lease') Lease? newLease
});


@override $LeaseCopyWith<$Res>? get currentLease;@override $LeaseCopyWith<$Res>? get newLease;

}
/// @nodoc
class __$LeaseRenewalCopyWithImpl<$Res>
    implements _$LeaseRenewalCopyWith<$Res> {
  __$LeaseRenewalCopyWithImpl(this._self, this._then);

  final _LeaseRenewal _self;
  final $Res Function(_LeaseRenewal) _then;

/// Create a copy of LeaseRenewal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? orgId = null,Object? currentLeaseId = null,Object? newLeaseId = freezed,Object? unitId = null,Object? residentId = null,Object? status = null,Object? currentRent = null,Object? proposedRent = null,Object? proposalSentAt = null,Object? proposalNotes = freezed,Object? confirmationDeadline = null,Object? tenantDecision = freezed,Object? tenantDecidedAt = freezed,Object? termsAcceptedAt = freezed,Object? paymentTermsAcceptedAt = freezed,Object? rulesAcceptedAt = freezed,Object? chequeNumber = freezed,Object? chequeBankName = freezed,Object? chequeDate = freezed,Object? chequeAmount = freezed,Object? chequeCopyPath = freezed,Object? chequeSubmittedAt = freezed,Object? createdBy = freezed,Object? completedAt = freezed,Object? createdAt = null,Object? updatedAt = null,Object? currentLease = freezed,Object? newLease = freezed,}) {
  return _then(_LeaseRenewal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as String,currentLeaseId: null == currentLeaseId ? _self.currentLeaseId : currentLeaseId // ignore: cast_nullable_to_non_nullable
as String,newLeaseId: freezed == newLeaseId ? _self.newLeaseId : newLeaseId // ignore: cast_nullable_to_non_nullable
as String?,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,residentId: null == residentId ? _self.residentId : residentId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeaseRenewalStatus,currentRent: null == currentRent ? _self.currentRent : currentRent // ignore: cast_nullable_to_non_nullable
as double,proposedRent: null == proposedRent ? _self.proposedRent : proposedRent // ignore: cast_nullable_to_non_nullable
as double,proposalSentAt: null == proposalSentAt ? _self.proposalSentAt : proposalSentAt // ignore: cast_nullable_to_non_nullable
as DateTime,proposalNotes: freezed == proposalNotes ? _self.proposalNotes : proposalNotes // ignore: cast_nullable_to_non_nullable
as String?,confirmationDeadline: null == confirmationDeadline ? _self.confirmationDeadline : confirmationDeadline // ignore: cast_nullable_to_non_nullable
as DateTime,tenantDecision: freezed == tenantDecision ? _self.tenantDecision : tenantDecision // ignore: cast_nullable_to_non_nullable
as String?,tenantDecidedAt: freezed == tenantDecidedAt ? _self.tenantDecidedAt : tenantDecidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,termsAcceptedAt: freezed == termsAcceptedAt ? _self.termsAcceptedAt : termsAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,paymentTermsAcceptedAt: freezed == paymentTermsAcceptedAt ? _self.paymentTermsAcceptedAt : paymentTermsAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rulesAcceptedAt: freezed == rulesAcceptedAt ? _self.rulesAcceptedAt : rulesAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,chequeNumber: freezed == chequeNumber ? _self.chequeNumber : chequeNumber // ignore: cast_nullable_to_non_nullable
as String?,chequeBankName: freezed == chequeBankName ? _self.chequeBankName : chequeBankName // ignore: cast_nullable_to_non_nullable
as String?,chequeDate: freezed == chequeDate ? _self.chequeDate : chequeDate // ignore: cast_nullable_to_non_nullable
as DateTime?,chequeAmount: freezed == chequeAmount ? _self.chequeAmount : chequeAmount // ignore: cast_nullable_to_non_nullable
as double?,chequeCopyPath: freezed == chequeCopyPath ? _self.chequeCopyPath : chequeCopyPath // ignore: cast_nullable_to_non_nullable
as String?,chequeSubmittedAt: freezed == chequeSubmittedAt ? _self.chequeSubmittedAt : chequeSubmittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,currentLease: freezed == currentLease ? _self.currentLease : currentLease // ignore: cast_nullable_to_non_nullable
as Lease?,newLease: freezed == newLease ? _self.newLease : newLease // ignore: cast_nullable_to_non_nullable
as Lease?,
  ));
}

/// Create a copy of LeaseRenewal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaseCopyWith<$Res>? get currentLease {
    if (_self.currentLease == null) {
    return null;
  }

  return $LeaseCopyWith<$Res>(_self.currentLease!, (value) {
    return _then(_self.copyWith(currentLease: value));
  });
}/// Create a copy of LeaseRenewal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaseCopyWith<$Res>? get newLease {
    if (_self.newLease == null) {
    return null;
  }

  return $LeaseCopyWith<$Res>(_self.newLease!, (value) {
    return _then(_self.copyWith(newLease: value));
  });
}
}

// dart format on
