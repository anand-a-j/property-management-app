// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resident_lease_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ResidentLeaseDetails {

@JsonKey(name: 'lease_id') String get leaseId;@JsonKey(name: 'lease_number') String get leaseNumber;@JsonKey(name: 'lease_url') String? get leaseUrl;@JsonKey(name: 'resident_id') String get residentId;@JsonKey(name: 'previous_lease_id') String? get previousLeaseId;@JsonKey(name: 'lease_status') LeaseStatus get leaseStatus;@JsonKey(name: 'start_date') DateTime get startDate;@JsonKey(name: 'end_date') DateTime get endDate;@JsonKey(name: 'annual_rent') double get annualRent;@JsonKey(name: 'security_deposit') double get securityDeposit;@JsonKey(name: 'payment_frequency') String get paymentFrequency;@JsonKey(name: 'number_of_cheques') int get numberOfCheques;@JsonKey(name: 'lease_description') String? get leaseDescription;@JsonKey(name: 'unit_id') String get unitId;@JsonKey(name: 'unit_name') String get unitName;@JsonKey(name: 'community_id') String get communityId;@JsonKey(name: 'community_name') String get communityName;@JsonKey(name: 'move_in_id') String? get moveInId;@JsonKey(name: 'move_in_status') LeaseMovementStatus? get moveInStatus;@JsonKey(name: 'manager_rejection_reason') String? get managerRejectionReason;@JsonKey(name: 'onboarding_submitted_at') DateTime? get onboardingSubmittedAt;@JsonKey(name: 'preferred_move_in_at') DateTime? get preferredMoveInAt;@JsonKey(name: 'move_in_details_submitted_at') DateTime? get moveInDetailsSubmittedAt;@JsonKey(name: 'active_renewal_id') String? get activeRenewalId;@JsonKey(name: 'active_renewal_status') LeaseRenewalStatus? get activeRenewalStatus;@JsonKey(name: 'renewal_proposed_rent') double? get renewalProposedRent;@JsonKey(name: 'renewal_confirmation_deadline') DateTime? get renewalConfirmationDeadline;@JsonKey(name: 'renewal_new_lease_id') String? get renewalNewLeaseId;@JsonKey(name: 'active_move_out_id') String? get activeMoveOutId;@JsonKey(name: 'active_move_out_status') LeaseMoveOutStatus? get activeMoveOutStatus;
/// Create a copy of ResidentLeaseDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResidentLeaseDetailsCopyWith<ResidentLeaseDetails> get copyWith => _$ResidentLeaseDetailsCopyWithImpl<ResidentLeaseDetails>(this as ResidentLeaseDetails, _$identity);

  /// Serializes this ResidentLeaseDetails to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ResidentLeaseDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResidentLeaseDetails&&(identical(other.leaseId, _this.leaseId) || other.leaseId == _this.leaseId)&&(identical(other.leaseNumber, _this.leaseNumber) || other.leaseNumber == _this.leaseNumber)&&(identical(other.leaseUrl, _this.leaseUrl) || other.leaseUrl == _this.leaseUrl)&&(identical(other.residentId, _this.residentId) || other.residentId == _this.residentId)&&(identical(other.previousLeaseId, _this.previousLeaseId) || other.previousLeaseId == _this.previousLeaseId)&&(identical(other.leaseStatus, _this.leaseStatus) || other.leaseStatus == _this.leaseStatus)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.annualRent, _this.annualRent) || other.annualRent == _this.annualRent)&&(identical(other.securityDeposit, _this.securityDeposit) || other.securityDeposit == _this.securityDeposit)&&(identical(other.paymentFrequency, _this.paymentFrequency) || other.paymentFrequency == _this.paymentFrequency)&&(identical(other.numberOfCheques, _this.numberOfCheques) || other.numberOfCheques == _this.numberOfCheques)&&(identical(other.leaseDescription, _this.leaseDescription) || other.leaseDescription == _this.leaseDescription)&&(identical(other.unitId, _this.unitId) || other.unitId == _this.unitId)&&(identical(other.unitName, _this.unitName) || other.unitName == _this.unitName)&&(identical(other.communityId, _this.communityId) || other.communityId == _this.communityId)&&(identical(other.communityName, _this.communityName) || other.communityName == _this.communityName)&&(identical(other.moveInId, _this.moveInId) || other.moveInId == _this.moveInId)&&(identical(other.moveInStatus, _this.moveInStatus) || other.moveInStatus == _this.moveInStatus)&&(identical(other.managerRejectionReason, _this.managerRejectionReason) || other.managerRejectionReason == _this.managerRejectionReason)&&(identical(other.onboardingSubmittedAt, _this.onboardingSubmittedAt) || other.onboardingSubmittedAt == _this.onboardingSubmittedAt)&&(identical(other.preferredMoveInAt, _this.preferredMoveInAt) || other.preferredMoveInAt == _this.preferredMoveInAt)&&(identical(other.moveInDetailsSubmittedAt, _this.moveInDetailsSubmittedAt) || other.moveInDetailsSubmittedAt == _this.moveInDetailsSubmittedAt)&&(identical(other.activeRenewalId, _this.activeRenewalId) || other.activeRenewalId == _this.activeRenewalId)&&(identical(other.activeRenewalStatus, _this.activeRenewalStatus) || other.activeRenewalStatus == _this.activeRenewalStatus)&&(identical(other.renewalProposedRent, _this.renewalProposedRent) || other.renewalProposedRent == _this.renewalProposedRent)&&(identical(other.renewalConfirmationDeadline, _this.renewalConfirmationDeadline) || other.renewalConfirmationDeadline == _this.renewalConfirmationDeadline)&&(identical(other.renewalNewLeaseId, _this.renewalNewLeaseId) || other.renewalNewLeaseId == _this.renewalNewLeaseId)&&(identical(other.activeMoveOutId, _this.activeMoveOutId) || other.activeMoveOutId == _this.activeMoveOutId)&&(identical(other.activeMoveOutStatus, _this.activeMoveOutStatus) || other.activeMoveOutStatus == _this.activeMoveOutStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ResidentLeaseDetails;
  return Object.hashAll([runtimeType,_this.leaseId,_this.leaseNumber,_this.leaseUrl,_this.residentId,_this.previousLeaseId,_this.leaseStatus,_this.startDate,_this.endDate,_this.annualRent,_this.securityDeposit,_this.paymentFrequency,_this.numberOfCheques,_this.leaseDescription,_this.unitId,_this.unitName,_this.communityId,_this.communityName,_this.moveInId,_this.moveInStatus,_this.managerRejectionReason,_this.onboardingSubmittedAt,_this.preferredMoveInAt,_this.moveInDetailsSubmittedAt,_this.activeRenewalId,_this.activeRenewalStatus,_this.renewalProposedRent,_this.renewalConfirmationDeadline,_this.renewalNewLeaseId,_this.activeMoveOutId,_this.activeMoveOutStatus]);
}

@override
String toString() {
  final _this = this as ResidentLeaseDetails;
  return 'ResidentLeaseDetails(leaseId: ${_this.leaseId}, leaseNumber: ${_this.leaseNumber}, leaseUrl: ${_this.leaseUrl}, residentId: ${_this.residentId}, previousLeaseId: ${_this.previousLeaseId}, leaseStatus: ${_this.leaseStatus}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, annualRent: ${_this.annualRent}, securityDeposit: ${_this.securityDeposit}, paymentFrequency: ${_this.paymentFrequency}, numberOfCheques: ${_this.numberOfCheques}, leaseDescription: ${_this.leaseDescription}, unitId: ${_this.unitId}, unitName: ${_this.unitName}, communityId: ${_this.communityId}, communityName: ${_this.communityName}, moveInId: ${_this.moveInId}, moveInStatus: ${_this.moveInStatus}, managerRejectionReason: ${_this.managerRejectionReason}, onboardingSubmittedAt: ${_this.onboardingSubmittedAt}, preferredMoveInAt: ${_this.preferredMoveInAt}, moveInDetailsSubmittedAt: ${_this.moveInDetailsSubmittedAt}, activeRenewalId: ${_this.activeRenewalId}, activeRenewalStatus: ${_this.activeRenewalStatus}, renewalProposedRent: ${_this.renewalProposedRent}, renewalConfirmationDeadline: ${_this.renewalConfirmationDeadline}, renewalNewLeaseId: ${_this.renewalNewLeaseId}, activeMoveOutId: ${_this.activeMoveOutId}, activeMoveOutStatus: ${_this.activeMoveOutStatus})';
}


}

/// @nodoc
abstract mixin class $ResidentLeaseDetailsCopyWith<$Res>  {
  factory $ResidentLeaseDetailsCopyWith(ResidentLeaseDetails value, $Res Function(ResidentLeaseDetails) _then) = _$ResidentLeaseDetailsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'lease_id') String leaseId,@JsonKey(name: 'lease_number') String leaseNumber,@JsonKey(name: 'lease_url') String? leaseUrl,@JsonKey(name: 'resident_id') String residentId,@JsonKey(name: 'previous_lease_id') String? previousLeaseId,@JsonKey(name: 'lease_status') LeaseStatus leaseStatus,@JsonKey(name: 'start_date') DateTime startDate,@JsonKey(name: 'end_date') DateTime endDate,@JsonKey(name: 'annual_rent') double annualRent,@JsonKey(name: 'security_deposit') double securityDeposit,@JsonKey(name: 'payment_frequency') String paymentFrequency,@JsonKey(name: 'number_of_cheques') int numberOfCheques,@JsonKey(name: 'lease_description') String? leaseDescription,@JsonKey(name: 'unit_id') String unitId,@JsonKey(name: 'unit_name') String unitName,@JsonKey(name: 'community_id') String communityId,@JsonKey(name: 'community_name') String communityName,@JsonKey(name: 'move_in_id') String? moveInId,@JsonKey(name: 'move_in_status') LeaseMovementStatus? moveInStatus,@JsonKey(name: 'manager_rejection_reason') String? managerRejectionReason,@JsonKey(name: 'onboarding_submitted_at') DateTime? onboardingSubmittedAt,@JsonKey(name: 'preferred_move_in_at') DateTime? preferredMoveInAt,@JsonKey(name: 'move_in_details_submitted_at') DateTime? moveInDetailsSubmittedAt,@JsonKey(name: 'active_renewal_id') String? activeRenewalId,@JsonKey(name: 'active_renewal_status') LeaseRenewalStatus? activeRenewalStatus,@JsonKey(name: 'renewal_proposed_rent') double? renewalProposedRent,@JsonKey(name: 'renewal_confirmation_deadline') DateTime? renewalConfirmationDeadline,@JsonKey(name: 'renewal_new_lease_id') String? renewalNewLeaseId,@JsonKey(name: 'active_move_out_id') String? activeMoveOutId,@JsonKey(name: 'active_move_out_status') LeaseMoveOutStatus? activeMoveOutStatus
});




}
/// @nodoc
class _$ResidentLeaseDetailsCopyWithImpl<$Res>
    implements $ResidentLeaseDetailsCopyWith<$Res> {
  _$ResidentLeaseDetailsCopyWithImpl(this._self, this._then);

  final ResidentLeaseDetails _self;
  final $Res Function(ResidentLeaseDetails) _then;

/// Create a copy of ResidentLeaseDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leaseId = null,Object? leaseNumber = null,Object? leaseUrl = freezed,Object? residentId = null,Object? previousLeaseId = freezed,Object? leaseStatus = null,Object? startDate = null,Object? endDate = null,Object? annualRent = null,Object? securityDeposit = null,Object? paymentFrequency = null,Object? numberOfCheques = null,Object? leaseDescription = freezed,Object? unitId = null,Object? unitName = null,Object? communityId = null,Object? communityName = null,Object? moveInId = freezed,Object? moveInStatus = freezed,Object? managerRejectionReason = freezed,Object? onboardingSubmittedAt = freezed,Object? preferredMoveInAt = freezed,Object? moveInDetailsSubmittedAt = freezed,Object? activeRenewalId = freezed,Object? activeRenewalStatus = freezed,Object? renewalProposedRent = freezed,Object? renewalConfirmationDeadline = freezed,Object? renewalNewLeaseId = freezed,Object? activeMoveOutId = freezed,Object? activeMoveOutStatus = freezed,}) {
  return _then(ResidentLeaseDetails(
leaseId: null == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String,leaseNumber: null == leaseNumber ? _self.leaseNumber : leaseNumber // ignore: cast_nullable_to_non_nullable
as String,leaseUrl: freezed == leaseUrl ? _self.leaseUrl : leaseUrl // ignore: cast_nullable_to_non_nullable
as String?,residentId: null == residentId ? _self.residentId : residentId // ignore: cast_nullable_to_non_nullable
as String,previousLeaseId: freezed == previousLeaseId ? _self.previousLeaseId : previousLeaseId // ignore: cast_nullable_to_non_nullable
as String?,leaseStatus: null == leaseStatus ? _self.leaseStatus : leaseStatus // ignore: cast_nullable_to_non_nullable
as LeaseStatus,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,annualRent: null == annualRent ? _self.annualRent : annualRent // ignore: cast_nullable_to_non_nullable
as double,securityDeposit: null == securityDeposit ? _self.securityDeposit : securityDeposit // ignore: cast_nullable_to_non_nullable
as double,paymentFrequency: null == paymentFrequency ? _self.paymentFrequency : paymentFrequency // ignore: cast_nullable_to_non_nullable
as String,numberOfCheques: null == numberOfCheques ? _self.numberOfCheques : numberOfCheques // ignore: cast_nullable_to_non_nullable
as int,leaseDescription: freezed == leaseDescription ? _self.leaseDescription : leaseDescription // ignore: cast_nullable_to_non_nullable
as String?,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,unitName: null == unitName ? _self.unitName : unitName // ignore: cast_nullable_to_non_nullable
as String,communityId: null == communityId ? _self.communityId : communityId // ignore: cast_nullable_to_non_nullable
as String,communityName: null == communityName ? _self.communityName : communityName // ignore: cast_nullable_to_non_nullable
as String,moveInId: freezed == moveInId ? _self.moveInId : moveInId // ignore: cast_nullable_to_non_nullable
as String?,moveInStatus: freezed == moveInStatus ? _self.moveInStatus : moveInStatus // ignore: cast_nullable_to_non_nullable
as LeaseMovementStatus?,managerRejectionReason: freezed == managerRejectionReason ? _self.managerRejectionReason : managerRejectionReason // ignore: cast_nullable_to_non_nullable
as String?,onboardingSubmittedAt: freezed == onboardingSubmittedAt ? _self.onboardingSubmittedAt : onboardingSubmittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,preferredMoveInAt: freezed == preferredMoveInAt ? _self.preferredMoveInAt : preferredMoveInAt // ignore: cast_nullable_to_non_nullable
as DateTime?,moveInDetailsSubmittedAt: freezed == moveInDetailsSubmittedAt ? _self.moveInDetailsSubmittedAt : moveInDetailsSubmittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,activeRenewalId: freezed == activeRenewalId ? _self.activeRenewalId : activeRenewalId // ignore: cast_nullable_to_non_nullable
as String?,activeRenewalStatus: freezed == activeRenewalStatus ? _self.activeRenewalStatus : activeRenewalStatus // ignore: cast_nullable_to_non_nullable
as LeaseRenewalStatus?,renewalProposedRent: freezed == renewalProposedRent ? _self.renewalProposedRent : renewalProposedRent // ignore: cast_nullable_to_non_nullable
as double?,renewalConfirmationDeadline: freezed == renewalConfirmationDeadline ? _self.renewalConfirmationDeadline : renewalConfirmationDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,renewalNewLeaseId: freezed == renewalNewLeaseId ? _self.renewalNewLeaseId : renewalNewLeaseId // ignore: cast_nullable_to_non_nullable
as String?,activeMoveOutId: freezed == activeMoveOutId ? _self.activeMoveOutId : activeMoveOutId // ignore: cast_nullable_to_non_nullable
as String?,activeMoveOutStatus: freezed == activeMoveOutStatus ? _self.activeMoveOutStatus : activeMoveOutStatus // ignore: cast_nullable_to_non_nullable
as LeaseMoveOutStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [ResidentLeaseDetails].
extension ResidentLeaseDetailsPatterns on ResidentLeaseDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResidentLeaseDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResidentLeaseDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResidentLeaseDetails value)  $default,){
final _that = this;
switch (_that) {
case _ResidentLeaseDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResidentLeaseDetails value)?  $default,){
final _that = this;
switch (_that) {
case _ResidentLeaseDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'lease_id')  String leaseId, @JsonKey(name: 'lease_number')  String leaseNumber, @JsonKey(name: 'lease_url')  String? leaseUrl, @JsonKey(name: 'resident_id')  String residentId, @JsonKey(name: 'previous_lease_id')  String? previousLeaseId, @JsonKey(name: 'lease_status')  LeaseStatus leaseStatus, @JsonKey(name: 'start_date')  DateTime startDate, @JsonKey(name: 'end_date')  DateTime endDate, @JsonKey(name: 'annual_rent')  double annualRent, @JsonKey(name: 'security_deposit')  double securityDeposit, @JsonKey(name: 'payment_frequency')  String paymentFrequency, @JsonKey(name: 'number_of_cheques')  int numberOfCheques, @JsonKey(name: 'lease_description')  String? leaseDescription, @JsonKey(name: 'unit_id')  String unitId, @JsonKey(name: 'unit_name')  String unitName, @JsonKey(name: 'community_id')  String communityId, @JsonKey(name: 'community_name')  String communityName, @JsonKey(name: 'move_in_id')  String? moveInId, @JsonKey(name: 'move_in_status')  LeaseMovementStatus? moveInStatus, @JsonKey(name: 'manager_rejection_reason')  String? managerRejectionReason, @JsonKey(name: 'onboarding_submitted_at')  DateTime? onboardingSubmittedAt, @JsonKey(name: 'preferred_move_in_at')  DateTime? preferredMoveInAt, @JsonKey(name: 'move_in_details_submitted_at')  DateTime? moveInDetailsSubmittedAt, @JsonKey(name: 'active_renewal_id')  String? activeRenewalId, @JsonKey(name: 'active_renewal_status')  LeaseRenewalStatus? activeRenewalStatus, @JsonKey(name: 'renewal_proposed_rent')  double? renewalProposedRent, @JsonKey(name: 'renewal_confirmation_deadline')  DateTime? renewalConfirmationDeadline, @JsonKey(name: 'renewal_new_lease_id')  String? renewalNewLeaseId, @JsonKey(name: 'active_move_out_id')  String? activeMoveOutId, @JsonKey(name: 'active_move_out_status')  LeaseMoveOutStatus? activeMoveOutStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResidentLeaseDetails() when $default != null:
return $default(_that.leaseId,_that.leaseNumber,_that.leaseUrl,_that.residentId,_that.previousLeaseId,_that.leaseStatus,_that.startDate,_that.endDate,_that.annualRent,_that.securityDeposit,_that.paymentFrequency,_that.numberOfCheques,_that.leaseDescription,_that.unitId,_that.unitName,_that.communityId,_that.communityName,_that.moveInId,_that.moveInStatus,_that.managerRejectionReason,_that.onboardingSubmittedAt,_that.preferredMoveInAt,_that.moveInDetailsSubmittedAt,_that.activeRenewalId,_that.activeRenewalStatus,_that.renewalProposedRent,_that.renewalConfirmationDeadline,_that.renewalNewLeaseId,_that.activeMoveOutId,_that.activeMoveOutStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'lease_id')  String leaseId, @JsonKey(name: 'lease_number')  String leaseNumber, @JsonKey(name: 'lease_url')  String? leaseUrl, @JsonKey(name: 'resident_id')  String residentId, @JsonKey(name: 'previous_lease_id')  String? previousLeaseId, @JsonKey(name: 'lease_status')  LeaseStatus leaseStatus, @JsonKey(name: 'start_date')  DateTime startDate, @JsonKey(name: 'end_date')  DateTime endDate, @JsonKey(name: 'annual_rent')  double annualRent, @JsonKey(name: 'security_deposit')  double securityDeposit, @JsonKey(name: 'payment_frequency')  String paymentFrequency, @JsonKey(name: 'number_of_cheques')  int numberOfCheques, @JsonKey(name: 'lease_description')  String? leaseDescription, @JsonKey(name: 'unit_id')  String unitId, @JsonKey(name: 'unit_name')  String unitName, @JsonKey(name: 'community_id')  String communityId, @JsonKey(name: 'community_name')  String communityName, @JsonKey(name: 'move_in_id')  String? moveInId, @JsonKey(name: 'move_in_status')  LeaseMovementStatus? moveInStatus, @JsonKey(name: 'manager_rejection_reason')  String? managerRejectionReason, @JsonKey(name: 'onboarding_submitted_at')  DateTime? onboardingSubmittedAt, @JsonKey(name: 'preferred_move_in_at')  DateTime? preferredMoveInAt, @JsonKey(name: 'move_in_details_submitted_at')  DateTime? moveInDetailsSubmittedAt, @JsonKey(name: 'active_renewal_id')  String? activeRenewalId, @JsonKey(name: 'active_renewal_status')  LeaseRenewalStatus? activeRenewalStatus, @JsonKey(name: 'renewal_proposed_rent')  double? renewalProposedRent, @JsonKey(name: 'renewal_confirmation_deadline')  DateTime? renewalConfirmationDeadline, @JsonKey(name: 'renewal_new_lease_id')  String? renewalNewLeaseId, @JsonKey(name: 'active_move_out_id')  String? activeMoveOutId, @JsonKey(name: 'active_move_out_status')  LeaseMoveOutStatus? activeMoveOutStatus)  $default,) {final _that = this;
switch (_that) {
case _ResidentLeaseDetails():
return $default(_that.leaseId,_that.leaseNumber,_that.leaseUrl,_that.residentId,_that.previousLeaseId,_that.leaseStatus,_that.startDate,_that.endDate,_that.annualRent,_that.securityDeposit,_that.paymentFrequency,_that.numberOfCheques,_that.leaseDescription,_that.unitId,_that.unitName,_that.communityId,_that.communityName,_that.moveInId,_that.moveInStatus,_that.managerRejectionReason,_that.onboardingSubmittedAt,_that.preferredMoveInAt,_that.moveInDetailsSubmittedAt,_that.activeRenewalId,_that.activeRenewalStatus,_that.renewalProposedRent,_that.renewalConfirmationDeadline,_that.renewalNewLeaseId,_that.activeMoveOutId,_that.activeMoveOutStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'lease_id')  String leaseId, @JsonKey(name: 'lease_number')  String leaseNumber, @JsonKey(name: 'lease_url')  String? leaseUrl, @JsonKey(name: 'resident_id')  String residentId, @JsonKey(name: 'previous_lease_id')  String? previousLeaseId, @JsonKey(name: 'lease_status')  LeaseStatus leaseStatus, @JsonKey(name: 'start_date')  DateTime startDate, @JsonKey(name: 'end_date')  DateTime endDate, @JsonKey(name: 'annual_rent')  double annualRent, @JsonKey(name: 'security_deposit')  double securityDeposit, @JsonKey(name: 'payment_frequency')  String paymentFrequency, @JsonKey(name: 'number_of_cheques')  int numberOfCheques, @JsonKey(name: 'lease_description')  String? leaseDescription, @JsonKey(name: 'unit_id')  String unitId, @JsonKey(name: 'unit_name')  String unitName, @JsonKey(name: 'community_id')  String communityId, @JsonKey(name: 'community_name')  String communityName, @JsonKey(name: 'move_in_id')  String? moveInId, @JsonKey(name: 'move_in_status')  LeaseMovementStatus? moveInStatus, @JsonKey(name: 'manager_rejection_reason')  String? managerRejectionReason, @JsonKey(name: 'onboarding_submitted_at')  DateTime? onboardingSubmittedAt, @JsonKey(name: 'preferred_move_in_at')  DateTime? preferredMoveInAt, @JsonKey(name: 'move_in_details_submitted_at')  DateTime? moveInDetailsSubmittedAt, @JsonKey(name: 'active_renewal_id')  String? activeRenewalId, @JsonKey(name: 'active_renewal_status')  LeaseRenewalStatus? activeRenewalStatus, @JsonKey(name: 'renewal_proposed_rent')  double? renewalProposedRent, @JsonKey(name: 'renewal_confirmation_deadline')  DateTime? renewalConfirmationDeadline, @JsonKey(name: 'renewal_new_lease_id')  String? renewalNewLeaseId, @JsonKey(name: 'active_move_out_id')  String? activeMoveOutId, @JsonKey(name: 'active_move_out_status')  LeaseMoveOutStatus? activeMoveOutStatus)?  $default,) {final _that = this;
switch (_that) {
case _ResidentLeaseDetails() when $default != null:
return $default(_that.leaseId,_that.leaseNumber,_that.leaseUrl,_that.residentId,_that.previousLeaseId,_that.leaseStatus,_that.startDate,_that.endDate,_that.annualRent,_that.securityDeposit,_that.paymentFrequency,_that.numberOfCheques,_that.leaseDescription,_that.unitId,_that.unitName,_that.communityId,_that.communityName,_that.moveInId,_that.moveInStatus,_that.managerRejectionReason,_that.onboardingSubmittedAt,_that.preferredMoveInAt,_that.moveInDetailsSubmittedAt,_that.activeRenewalId,_that.activeRenewalStatus,_that.renewalProposedRent,_that.renewalConfirmationDeadline,_that.renewalNewLeaseId,_that.activeMoveOutId,_that.activeMoveOutStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResidentLeaseDetails implements ResidentLeaseDetails {
  const _ResidentLeaseDetails({@JsonKey(name: 'lease_id') required this.leaseId, @JsonKey(name: 'lease_number') required this.leaseNumber, @JsonKey(name: 'lease_url') this.leaseUrl, @JsonKey(name: 'resident_id') required this.residentId, @JsonKey(name: 'previous_lease_id') this.previousLeaseId, @JsonKey(name: 'lease_status') required this.leaseStatus, @JsonKey(name: 'start_date') required this.startDate, @JsonKey(name: 'end_date') required this.endDate, @JsonKey(name: 'annual_rent') required this.annualRent, @JsonKey(name: 'security_deposit') required this.securityDeposit, @JsonKey(name: 'payment_frequency') required this.paymentFrequency, @JsonKey(name: 'number_of_cheques') required this.numberOfCheques, @JsonKey(name: 'lease_description') this.leaseDescription, @JsonKey(name: 'unit_id') required this.unitId, @JsonKey(name: 'unit_name') required this.unitName, @JsonKey(name: 'community_id') required this.communityId, @JsonKey(name: 'community_name') required this.communityName, @JsonKey(name: 'move_in_id') this.moveInId, @JsonKey(name: 'move_in_status') this.moveInStatus, @JsonKey(name: 'manager_rejection_reason') this.managerRejectionReason, @JsonKey(name: 'onboarding_submitted_at') this.onboardingSubmittedAt, @JsonKey(name: 'preferred_move_in_at') this.preferredMoveInAt, @JsonKey(name: 'move_in_details_submitted_at') this.moveInDetailsSubmittedAt, @JsonKey(name: 'active_renewal_id') this.activeRenewalId, @JsonKey(name: 'active_renewal_status') this.activeRenewalStatus, @JsonKey(name: 'renewal_proposed_rent') this.renewalProposedRent, @JsonKey(name: 'renewal_confirmation_deadline') this.renewalConfirmationDeadline, @JsonKey(name: 'renewal_new_lease_id') this.renewalNewLeaseId, @JsonKey(name: 'active_move_out_id') this.activeMoveOutId, @JsonKey(name: 'active_move_out_status') this.activeMoveOutStatus});
  factory _ResidentLeaseDetails.fromJson(Map<String, dynamic> json) => _$ResidentLeaseDetailsFromJson(json);

@override@JsonKey(name: 'lease_id') final  String leaseId;
@override@JsonKey(name: 'lease_number') final  String leaseNumber;
@override@JsonKey(name: 'lease_url') final  String? leaseUrl;
@override@JsonKey(name: 'resident_id') final  String residentId;
@override@JsonKey(name: 'previous_lease_id') final  String? previousLeaseId;
@override@JsonKey(name: 'lease_status') final  LeaseStatus leaseStatus;
@override@JsonKey(name: 'start_date') final  DateTime startDate;
@override@JsonKey(name: 'end_date') final  DateTime endDate;
@override@JsonKey(name: 'annual_rent') final  double annualRent;
@override@JsonKey(name: 'security_deposit') final  double securityDeposit;
@override@JsonKey(name: 'payment_frequency') final  String paymentFrequency;
@override@JsonKey(name: 'number_of_cheques') final  int numberOfCheques;
@override@JsonKey(name: 'lease_description') final  String? leaseDescription;
@override@JsonKey(name: 'unit_id') final  String unitId;
@override@JsonKey(name: 'unit_name') final  String unitName;
@override@JsonKey(name: 'community_id') final  String communityId;
@override@JsonKey(name: 'community_name') final  String communityName;
@override@JsonKey(name: 'move_in_id') final  String? moveInId;
@override@JsonKey(name: 'move_in_status') final  LeaseMovementStatus? moveInStatus;
@override@JsonKey(name: 'manager_rejection_reason') final  String? managerRejectionReason;
@override@JsonKey(name: 'onboarding_submitted_at') final  DateTime? onboardingSubmittedAt;
@override@JsonKey(name: 'preferred_move_in_at') final  DateTime? preferredMoveInAt;
@override@JsonKey(name: 'move_in_details_submitted_at') final  DateTime? moveInDetailsSubmittedAt;
@override@JsonKey(name: 'active_renewal_id') final  String? activeRenewalId;
@override@JsonKey(name: 'active_renewal_status') final  LeaseRenewalStatus? activeRenewalStatus;
@override@JsonKey(name: 'renewal_proposed_rent') final  double? renewalProposedRent;
@override@JsonKey(name: 'renewal_confirmation_deadline') final  DateTime? renewalConfirmationDeadline;
@override@JsonKey(name: 'renewal_new_lease_id') final  String? renewalNewLeaseId;
@override@JsonKey(name: 'active_move_out_id') final  String? activeMoveOutId;
@override@JsonKey(name: 'active_move_out_status') final  LeaseMoveOutStatus? activeMoveOutStatus;

/// Create a copy of ResidentLeaseDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResidentLeaseDetailsCopyWith<_ResidentLeaseDetails> get copyWith => __$ResidentLeaseDetailsCopyWithImpl<_ResidentLeaseDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResidentLeaseDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResidentLeaseDetails&&(identical(other.leaseId, leaseId) || other.leaseId == leaseId)&&(identical(other.leaseNumber, leaseNumber) || other.leaseNumber == leaseNumber)&&(identical(other.leaseUrl, leaseUrl) || other.leaseUrl == leaseUrl)&&(identical(other.residentId, residentId) || other.residentId == residentId)&&(identical(other.previousLeaseId, previousLeaseId) || other.previousLeaseId == previousLeaseId)&&(identical(other.leaseStatus, leaseStatus) || other.leaseStatus == leaseStatus)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.annualRent, annualRent) || other.annualRent == annualRent)&&(identical(other.securityDeposit, securityDeposit) || other.securityDeposit == securityDeposit)&&(identical(other.paymentFrequency, paymentFrequency) || other.paymentFrequency == paymentFrequency)&&(identical(other.numberOfCheques, numberOfCheques) || other.numberOfCheques == numberOfCheques)&&(identical(other.leaseDescription, leaseDescription) || other.leaseDescription == leaseDescription)&&(identical(other.unitId, unitId) || other.unitId == unitId)&&(identical(other.unitName, unitName) || other.unitName == unitName)&&(identical(other.communityId, communityId) || other.communityId == communityId)&&(identical(other.communityName, communityName) || other.communityName == communityName)&&(identical(other.moveInId, moveInId) || other.moveInId == moveInId)&&(identical(other.moveInStatus, moveInStatus) || other.moveInStatus == moveInStatus)&&(identical(other.managerRejectionReason, managerRejectionReason) || other.managerRejectionReason == managerRejectionReason)&&(identical(other.onboardingSubmittedAt, onboardingSubmittedAt) || other.onboardingSubmittedAt == onboardingSubmittedAt)&&(identical(other.preferredMoveInAt, preferredMoveInAt) || other.preferredMoveInAt == preferredMoveInAt)&&(identical(other.moveInDetailsSubmittedAt, moveInDetailsSubmittedAt) || other.moveInDetailsSubmittedAt == moveInDetailsSubmittedAt)&&(identical(other.activeRenewalId, activeRenewalId) || other.activeRenewalId == activeRenewalId)&&(identical(other.activeRenewalStatus, activeRenewalStatus) || other.activeRenewalStatus == activeRenewalStatus)&&(identical(other.renewalProposedRent, renewalProposedRent) || other.renewalProposedRent == renewalProposedRent)&&(identical(other.renewalConfirmationDeadline, renewalConfirmationDeadline) || other.renewalConfirmationDeadline == renewalConfirmationDeadline)&&(identical(other.renewalNewLeaseId, renewalNewLeaseId) || other.renewalNewLeaseId == renewalNewLeaseId)&&(identical(other.activeMoveOutId, activeMoveOutId) || other.activeMoveOutId == activeMoveOutId)&&(identical(other.activeMoveOutStatus, activeMoveOutStatus) || other.activeMoveOutStatus == activeMoveOutStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,leaseId,leaseNumber,leaseUrl,residentId,previousLeaseId,leaseStatus,startDate,endDate,annualRent,securityDeposit,paymentFrequency,numberOfCheques,leaseDescription,unitId,unitName,communityId,communityName,moveInId,moveInStatus,managerRejectionReason,onboardingSubmittedAt,preferredMoveInAt,moveInDetailsSubmittedAt,activeRenewalId,activeRenewalStatus,renewalProposedRent,renewalConfirmationDeadline,renewalNewLeaseId,activeMoveOutId,activeMoveOutStatus]);
}

@override
String toString() {
    return 'ResidentLeaseDetails(leaseId: $leaseId, leaseNumber: $leaseNumber, leaseUrl: $leaseUrl, residentId: $residentId, previousLeaseId: $previousLeaseId, leaseStatus: $leaseStatus, startDate: $startDate, endDate: $endDate, annualRent: $annualRent, securityDeposit: $securityDeposit, paymentFrequency: $paymentFrequency, numberOfCheques: $numberOfCheques, leaseDescription: $leaseDescription, unitId: $unitId, unitName: $unitName, communityId: $communityId, communityName: $communityName, moveInId: $moveInId, moveInStatus: $moveInStatus, managerRejectionReason: $managerRejectionReason, onboardingSubmittedAt: $onboardingSubmittedAt, preferredMoveInAt: $preferredMoveInAt, moveInDetailsSubmittedAt: $moveInDetailsSubmittedAt, activeRenewalId: $activeRenewalId, activeRenewalStatus: $activeRenewalStatus, renewalProposedRent: $renewalProposedRent, renewalConfirmationDeadline: $renewalConfirmationDeadline, renewalNewLeaseId: $renewalNewLeaseId, activeMoveOutId: $activeMoveOutId, activeMoveOutStatus: $activeMoveOutStatus)';
}


}

/// @nodoc
abstract mixin class _$ResidentLeaseDetailsCopyWith<$Res> implements $ResidentLeaseDetailsCopyWith<$Res> {
  factory _$ResidentLeaseDetailsCopyWith(_ResidentLeaseDetails value, $Res Function(_ResidentLeaseDetails) _then) = __$ResidentLeaseDetailsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'lease_id') String leaseId,@JsonKey(name: 'lease_number') String leaseNumber,@JsonKey(name: 'lease_url') String? leaseUrl,@JsonKey(name: 'resident_id') String residentId,@JsonKey(name: 'previous_lease_id') String? previousLeaseId,@JsonKey(name: 'lease_status') LeaseStatus leaseStatus,@JsonKey(name: 'start_date') DateTime startDate,@JsonKey(name: 'end_date') DateTime endDate,@JsonKey(name: 'annual_rent') double annualRent,@JsonKey(name: 'security_deposit') double securityDeposit,@JsonKey(name: 'payment_frequency') String paymentFrequency,@JsonKey(name: 'number_of_cheques') int numberOfCheques,@JsonKey(name: 'lease_description') String? leaseDescription,@JsonKey(name: 'unit_id') String unitId,@JsonKey(name: 'unit_name') String unitName,@JsonKey(name: 'community_id') String communityId,@JsonKey(name: 'community_name') String communityName,@JsonKey(name: 'move_in_id') String? moveInId,@JsonKey(name: 'move_in_status') LeaseMovementStatus? moveInStatus,@JsonKey(name: 'manager_rejection_reason') String? managerRejectionReason,@JsonKey(name: 'onboarding_submitted_at') DateTime? onboardingSubmittedAt,@JsonKey(name: 'preferred_move_in_at') DateTime? preferredMoveInAt,@JsonKey(name: 'move_in_details_submitted_at') DateTime? moveInDetailsSubmittedAt,@JsonKey(name: 'active_renewal_id') String? activeRenewalId,@JsonKey(name: 'active_renewal_status') LeaseRenewalStatus? activeRenewalStatus,@JsonKey(name: 'renewal_proposed_rent') double? renewalProposedRent,@JsonKey(name: 'renewal_confirmation_deadline') DateTime? renewalConfirmationDeadline,@JsonKey(name: 'renewal_new_lease_id') String? renewalNewLeaseId,@JsonKey(name: 'active_move_out_id') String? activeMoveOutId,@JsonKey(name: 'active_move_out_status') LeaseMoveOutStatus? activeMoveOutStatus
});




}
/// @nodoc
class __$ResidentLeaseDetailsCopyWithImpl<$Res>
    implements _$ResidentLeaseDetailsCopyWith<$Res> {
  __$ResidentLeaseDetailsCopyWithImpl(this._self, this._then);

  final _ResidentLeaseDetails _self;
  final $Res Function(_ResidentLeaseDetails) _then;

/// Create a copy of ResidentLeaseDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leaseId = null,Object? leaseNumber = null,Object? leaseUrl = freezed,Object? residentId = null,Object? previousLeaseId = freezed,Object? leaseStatus = null,Object? startDate = null,Object? endDate = null,Object? annualRent = null,Object? securityDeposit = null,Object? paymentFrequency = null,Object? numberOfCheques = null,Object? leaseDescription = freezed,Object? unitId = null,Object? unitName = null,Object? communityId = null,Object? communityName = null,Object? moveInId = freezed,Object? moveInStatus = freezed,Object? managerRejectionReason = freezed,Object? onboardingSubmittedAt = freezed,Object? preferredMoveInAt = freezed,Object? moveInDetailsSubmittedAt = freezed,Object? activeRenewalId = freezed,Object? activeRenewalStatus = freezed,Object? renewalProposedRent = freezed,Object? renewalConfirmationDeadline = freezed,Object? renewalNewLeaseId = freezed,Object? activeMoveOutId = freezed,Object? activeMoveOutStatus = freezed,}) {
  return _then(_ResidentLeaseDetails(
leaseId: null == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String,leaseNumber: null == leaseNumber ? _self.leaseNumber : leaseNumber // ignore: cast_nullable_to_non_nullable
as String,leaseUrl: freezed == leaseUrl ? _self.leaseUrl : leaseUrl // ignore: cast_nullable_to_non_nullable
as String?,residentId: null == residentId ? _self.residentId : residentId // ignore: cast_nullable_to_non_nullable
as String,previousLeaseId: freezed == previousLeaseId ? _self.previousLeaseId : previousLeaseId // ignore: cast_nullable_to_non_nullable
as String?,leaseStatus: null == leaseStatus ? _self.leaseStatus : leaseStatus // ignore: cast_nullable_to_non_nullable
as LeaseStatus,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,annualRent: null == annualRent ? _self.annualRent : annualRent // ignore: cast_nullable_to_non_nullable
as double,securityDeposit: null == securityDeposit ? _self.securityDeposit : securityDeposit // ignore: cast_nullable_to_non_nullable
as double,paymentFrequency: null == paymentFrequency ? _self.paymentFrequency : paymentFrequency // ignore: cast_nullable_to_non_nullable
as String,numberOfCheques: null == numberOfCheques ? _self.numberOfCheques : numberOfCheques // ignore: cast_nullable_to_non_nullable
as int,leaseDescription: freezed == leaseDescription ? _self.leaseDescription : leaseDescription // ignore: cast_nullable_to_non_nullable
as String?,unitId: null == unitId ? _self.unitId : unitId // ignore: cast_nullable_to_non_nullable
as String,unitName: null == unitName ? _self.unitName : unitName // ignore: cast_nullable_to_non_nullable
as String,communityId: null == communityId ? _self.communityId : communityId // ignore: cast_nullable_to_non_nullable
as String,communityName: null == communityName ? _self.communityName : communityName // ignore: cast_nullable_to_non_nullable
as String,moveInId: freezed == moveInId ? _self.moveInId : moveInId // ignore: cast_nullable_to_non_nullable
as String?,moveInStatus: freezed == moveInStatus ? _self.moveInStatus : moveInStatus // ignore: cast_nullable_to_non_nullable
as LeaseMovementStatus?,managerRejectionReason: freezed == managerRejectionReason ? _self.managerRejectionReason : managerRejectionReason // ignore: cast_nullable_to_non_nullable
as String?,onboardingSubmittedAt: freezed == onboardingSubmittedAt ? _self.onboardingSubmittedAt : onboardingSubmittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,preferredMoveInAt: freezed == preferredMoveInAt ? _self.preferredMoveInAt : preferredMoveInAt // ignore: cast_nullable_to_non_nullable
as DateTime?,moveInDetailsSubmittedAt: freezed == moveInDetailsSubmittedAt ? _self.moveInDetailsSubmittedAt : moveInDetailsSubmittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,activeRenewalId: freezed == activeRenewalId ? _self.activeRenewalId : activeRenewalId // ignore: cast_nullable_to_non_nullable
as String?,activeRenewalStatus: freezed == activeRenewalStatus ? _self.activeRenewalStatus : activeRenewalStatus // ignore: cast_nullable_to_non_nullable
as LeaseRenewalStatus?,renewalProposedRent: freezed == renewalProposedRent ? _self.renewalProposedRent : renewalProposedRent // ignore: cast_nullable_to_non_nullable
as double?,renewalConfirmationDeadline: freezed == renewalConfirmationDeadline ? _self.renewalConfirmationDeadline : renewalConfirmationDeadline // ignore: cast_nullable_to_non_nullable
as DateTime?,renewalNewLeaseId: freezed == renewalNewLeaseId ? _self.renewalNewLeaseId : renewalNewLeaseId // ignore: cast_nullable_to_non_nullable
as String?,activeMoveOutId: freezed == activeMoveOutId ? _self.activeMoveOutId : activeMoveOutId // ignore: cast_nullable_to_non_nullable
as String?,activeMoveOutStatus: freezed == activeMoveOutStatus ? _self.activeMoveOutStatus : activeMoveOutStatus // ignore: cast_nullable_to_non_nullable
as LeaseMoveOutStatus?,
  ));
}


}

// dart format on
