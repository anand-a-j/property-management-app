// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lease_movement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaseMovement {

 String get id;@JsonKey(name: 'lease_id') String get leaseId;@JsonKey(name: 'movement_type') LeaseMovementType get movementType; LeaseMovementStatus get status;@JsonKey(name: 'requested_by') String get requestedBy;@JsonKey(name: 'requested_at') DateTime get requestedAt;@JsonKey(name: 'invited_at') DateTime? get invitedAt;@JsonKey(name: 'onboarding_submitted_at') DateTime? get onboardingSubmittedAt;@JsonKey(name: 'lease_reviewed_at') DateTime? get leaseReviewedAt;@JsonKey(name: 'rules_accepted') bool get rulesAccepted;@JsonKey(name: 'has_vehicle') bool get hasVehicle;@JsonKey(name: 'access_cards_count') int? get accessCardsCount;@JsonKey(name: 'preferred_move_in_at') DateTime? get preferredMoveInAt;@JsonKey(name: 'move_in_details_submitted_at') DateTime? get moveInDetailsSubmittedAt;@JsonKey(name: 'manager_reviewed_by') String? get managerReviewedBy;@JsonKey(name: 'manager_reviewed_at') DateTime? get managerReviewedAt;@JsonKey(name: 'manager_rejection_reason') String? get managerRejectionReason;@JsonKey(name: 'security_reviewed_by') String? get securityReviewedBy;@JsonKey(name: 'security_reviewed_at') DateTime? get securityReviewedAt;@JsonKey(name: 'security_rejection_reason') String? get securityRejectionReason;@JsonKey(name: 'move_in_final_approved_by') String? get moveInFinalApprovedBy;@JsonKey(name: 'move_in_final_approved_at') DateTime? get moveInFinalApprovedAt;@JsonKey(name: 'completed_at') DateTime? get completedAt;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'co_occupants') List<LeaseCoOccupant> get coOccupants; List<LeaseVehicle> get vehicles;
/// Create a copy of LeaseMovement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaseMovementCopyWith<LeaseMovement> get copyWith => _$LeaseMovementCopyWithImpl<LeaseMovement>(this as LeaseMovement, _$identity);

  /// Serializes this LeaseMovement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LeaseMovement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaseMovement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.leaseId, _this.leaseId) || other.leaseId == _this.leaseId)&&(identical(other.movementType, _this.movementType) || other.movementType == _this.movementType)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.requestedBy, _this.requestedBy) || other.requestedBy == _this.requestedBy)&&(identical(other.requestedAt, _this.requestedAt) || other.requestedAt == _this.requestedAt)&&(identical(other.invitedAt, _this.invitedAt) || other.invitedAt == _this.invitedAt)&&(identical(other.onboardingSubmittedAt, _this.onboardingSubmittedAt) || other.onboardingSubmittedAt == _this.onboardingSubmittedAt)&&(identical(other.leaseReviewedAt, _this.leaseReviewedAt) || other.leaseReviewedAt == _this.leaseReviewedAt)&&(identical(other.rulesAccepted, _this.rulesAccepted) || other.rulesAccepted == _this.rulesAccepted)&&(identical(other.hasVehicle, _this.hasVehicle) || other.hasVehicle == _this.hasVehicle)&&(identical(other.accessCardsCount, _this.accessCardsCount) || other.accessCardsCount == _this.accessCardsCount)&&(identical(other.preferredMoveInAt, _this.preferredMoveInAt) || other.preferredMoveInAt == _this.preferredMoveInAt)&&(identical(other.moveInDetailsSubmittedAt, _this.moveInDetailsSubmittedAt) || other.moveInDetailsSubmittedAt == _this.moveInDetailsSubmittedAt)&&(identical(other.managerReviewedBy, _this.managerReviewedBy) || other.managerReviewedBy == _this.managerReviewedBy)&&(identical(other.managerReviewedAt, _this.managerReviewedAt) || other.managerReviewedAt == _this.managerReviewedAt)&&(identical(other.managerRejectionReason, _this.managerRejectionReason) || other.managerRejectionReason == _this.managerRejectionReason)&&(identical(other.securityReviewedBy, _this.securityReviewedBy) || other.securityReviewedBy == _this.securityReviewedBy)&&(identical(other.securityReviewedAt, _this.securityReviewedAt) || other.securityReviewedAt == _this.securityReviewedAt)&&(identical(other.securityRejectionReason, _this.securityRejectionReason) || other.securityRejectionReason == _this.securityRejectionReason)&&(identical(other.moveInFinalApprovedBy, _this.moveInFinalApprovedBy) || other.moveInFinalApprovedBy == _this.moveInFinalApprovedBy)&&(identical(other.moveInFinalApprovedAt, _this.moveInFinalApprovedAt) || other.moveInFinalApprovedAt == _this.moveInFinalApprovedAt)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&const DeepCollectionEquality().equals(other.coOccupants, _this.coOccupants)&&const DeepCollectionEquality().equals(other.vehicles, _this.vehicles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LeaseMovement;
  return Object.hashAll([runtimeType,_this.id,_this.leaseId,_this.movementType,_this.status,_this.requestedBy,_this.requestedAt,_this.invitedAt,_this.onboardingSubmittedAt,_this.leaseReviewedAt,_this.rulesAccepted,_this.hasVehicle,_this.accessCardsCount,_this.preferredMoveInAt,_this.moveInDetailsSubmittedAt,_this.managerReviewedBy,_this.managerReviewedAt,_this.managerRejectionReason,_this.securityReviewedBy,_this.securityReviewedAt,_this.securityRejectionReason,_this.moveInFinalApprovedBy,_this.moveInFinalApprovedAt,_this.completedAt,_this.createdAt,_this.updatedAt,const DeepCollectionEquality().hash(_this.coOccupants),const DeepCollectionEquality().hash(_this.vehicles)]);
}

@override
String toString() {
  final _this = this as LeaseMovement;
  return 'LeaseMovement(id: ${_this.id}, leaseId: ${_this.leaseId}, movementType: ${_this.movementType}, status: ${_this.status}, requestedBy: ${_this.requestedBy}, requestedAt: ${_this.requestedAt}, invitedAt: ${_this.invitedAt}, onboardingSubmittedAt: ${_this.onboardingSubmittedAt}, leaseReviewedAt: ${_this.leaseReviewedAt}, rulesAccepted: ${_this.rulesAccepted}, hasVehicle: ${_this.hasVehicle}, accessCardsCount: ${_this.accessCardsCount}, preferredMoveInAt: ${_this.preferredMoveInAt}, moveInDetailsSubmittedAt: ${_this.moveInDetailsSubmittedAt}, managerReviewedBy: ${_this.managerReviewedBy}, managerReviewedAt: ${_this.managerReviewedAt}, managerRejectionReason: ${_this.managerRejectionReason}, securityReviewedBy: ${_this.securityReviewedBy}, securityReviewedAt: ${_this.securityReviewedAt}, securityRejectionReason: ${_this.securityRejectionReason}, moveInFinalApprovedBy: ${_this.moveInFinalApprovedBy}, moveInFinalApprovedAt: ${_this.moveInFinalApprovedAt}, completedAt: ${_this.completedAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, coOccupants: ${_this.coOccupants}, vehicles: ${_this.vehicles})';
}


}

/// @nodoc
abstract mixin class $LeaseMovementCopyWith<$Res>  {
  factory $LeaseMovementCopyWith(LeaseMovement value, $Res Function(LeaseMovement) _then) = _$LeaseMovementCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'lease_id') String leaseId,@JsonKey(name: 'movement_type') LeaseMovementType movementType, LeaseMovementStatus status,@JsonKey(name: 'requested_by') String requestedBy,@JsonKey(name: 'requested_at') DateTime requestedAt,@JsonKey(name: 'invited_at') DateTime? invitedAt,@JsonKey(name: 'onboarding_submitted_at') DateTime? onboardingSubmittedAt,@JsonKey(name: 'lease_reviewed_at') DateTime? leaseReviewedAt,@JsonKey(name: 'rules_accepted') bool rulesAccepted,@JsonKey(name: 'has_vehicle') bool hasVehicle,@JsonKey(name: 'access_cards_count') int? accessCardsCount,@JsonKey(name: 'preferred_move_in_at') DateTime? preferredMoveInAt,@JsonKey(name: 'move_in_details_submitted_at') DateTime? moveInDetailsSubmittedAt,@JsonKey(name: 'manager_reviewed_by') String? managerReviewedBy,@JsonKey(name: 'manager_reviewed_at') DateTime? managerReviewedAt,@JsonKey(name: 'manager_rejection_reason') String? managerRejectionReason,@JsonKey(name: 'security_reviewed_by') String? securityReviewedBy,@JsonKey(name: 'security_reviewed_at') DateTime? securityReviewedAt,@JsonKey(name: 'security_rejection_reason') String? securityRejectionReason,@JsonKey(name: 'move_in_final_approved_by') String? moveInFinalApprovedBy,@JsonKey(name: 'move_in_final_approved_at') DateTime? moveInFinalApprovedAt,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'co_occupants') List<LeaseCoOccupant> coOccupants, List<LeaseVehicle> vehicles
});




}
/// @nodoc
class _$LeaseMovementCopyWithImpl<$Res>
    implements $LeaseMovementCopyWith<$Res> {
  _$LeaseMovementCopyWithImpl(this._self, this._then);

  final LeaseMovement _self;
  final $Res Function(LeaseMovement) _then;

/// Create a copy of LeaseMovement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? leaseId = null,Object? movementType = null,Object? status = null,Object? requestedBy = null,Object? requestedAt = null,Object? invitedAt = freezed,Object? onboardingSubmittedAt = freezed,Object? leaseReviewedAt = freezed,Object? rulesAccepted = null,Object? hasVehicle = null,Object? accessCardsCount = freezed,Object? preferredMoveInAt = freezed,Object? moveInDetailsSubmittedAt = freezed,Object? managerReviewedBy = freezed,Object? managerReviewedAt = freezed,Object? managerRejectionReason = freezed,Object? securityReviewedBy = freezed,Object? securityReviewedAt = freezed,Object? securityRejectionReason = freezed,Object? moveInFinalApprovedBy = freezed,Object? moveInFinalApprovedAt = freezed,Object? completedAt = freezed,Object? createdAt = null,Object? updatedAt = null,Object? coOccupants = null,Object? vehicles = null,}) {
  return _then(LeaseMovement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,leaseId: null == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String,movementType: null == movementType ? _self.movementType : movementType // ignore: cast_nullable_to_non_nullable
as LeaseMovementType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeaseMovementStatus,requestedBy: null == requestedBy ? _self.requestedBy : requestedBy // ignore: cast_nullable_to_non_nullable
as String,requestedAt: null == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime,invitedAt: freezed == invitedAt ? _self.invitedAt : invitedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,onboardingSubmittedAt: freezed == onboardingSubmittedAt ? _self.onboardingSubmittedAt : onboardingSubmittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,leaseReviewedAt: freezed == leaseReviewedAt ? _self.leaseReviewedAt : leaseReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rulesAccepted: null == rulesAccepted ? _self.rulesAccepted : rulesAccepted // ignore: cast_nullable_to_non_nullable
as bool,hasVehicle: null == hasVehicle ? _self.hasVehicle : hasVehicle // ignore: cast_nullable_to_non_nullable
as bool,accessCardsCount: freezed == accessCardsCount ? _self.accessCardsCount : accessCardsCount // ignore: cast_nullable_to_non_nullable
as int?,preferredMoveInAt: freezed == preferredMoveInAt ? _self.preferredMoveInAt : preferredMoveInAt // ignore: cast_nullable_to_non_nullable
as DateTime?,moveInDetailsSubmittedAt: freezed == moveInDetailsSubmittedAt ? _self.moveInDetailsSubmittedAt : moveInDetailsSubmittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,managerReviewedBy: freezed == managerReviewedBy ? _self.managerReviewedBy : managerReviewedBy // ignore: cast_nullable_to_non_nullable
as String?,managerReviewedAt: freezed == managerReviewedAt ? _self.managerReviewedAt : managerReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,managerRejectionReason: freezed == managerRejectionReason ? _self.managerRejectionReason : managerRejectionReason // ignore: cast_nullable_to_non_nullable
as String?,securityReviewedBy: freezed == securityReviewedBy ? _self.securityReviewedBy : securityReviewedBy // ignore: cast_nullable_to_non_nullable
as String?,securityReviewedAt: freezed == securityReviewedAt ? _self.securityReviewedAt : securityReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,securityRejectionReason: freezed == securityRejectionReason ? _self.securityRejectionReason : securityRejectionReason // ignore: cast_nullable_to_non_nullable
as String?,moveInFinalApprovedBy: freezed == moveInFinalApprovedBy ? _self.moveInFinalApprovedBy : moveInFinalApprovedBy // ignore: cast_nullable_to_non_nullable
as String?,moveInFinalApprovedAt: freezed == moveInFinalApprovedAt ? _self.moveInFinalApprovedAt : moveInFinalApprovedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,coOccupants: null == coOccupants ? _self.coOccupants : coOccupants // ignore: cast_nullable_to_non_nullable
as List<LeaseCoOccupant>,vehicles: null == vehicles ? _self.vehicles : vehicles // ignore: cast_nullable_to_non_nullable
as List<LeaseVehicle>,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaseMovement].
extension LeaseMovementPatterns on LeaseMovement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaseMovement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaseMovement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaseMovement value)  $default,){
final _that = this;
switch (_that) {
case _LeaseMovement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaseMovement value)?  $default,){
final _that = this;
switch (_that) {
case _LeaseMovement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'lease_id')  String leaseId, @JsonKey(name: 'movement_type')  LeaseMovementType movementType,  LeaseMovementStatus status, @JsonKey(name: 'requested_by')  String requestedBy, @JsonKey(name: 'requested_at')  DateTime requestedAt, @JsonKey(name: 'invited_at')  DateTime? invitedAt, @JsonKey(name: 'onboarding_submitted_at')  DateTime? onboardingSubmittedAt, @JsonKey(name: 'lease_reviewed_at')  DateTime? leaseReviewedAt, @JsonKey(name: 'rules_accepted')  bool rulesAccepted, @JsonKey(name: 'has_vehicle')  bool hasVehicle, @JsonKey(name: 'access_cards_count')  int? accessCardsCount, @JsonKey(name: 'preferred_move_in_at')  DateTime? preferredMoveInAt, @JsonKey(name: 'move_in_details_submitted_at')  DateTime? moveInDetailsSubmittedAt, @JsonKey(name: 'manager_reviewed_by')  String? managerReviewedBy, @JsonKey(name: 'manager_reviewed_at')  DateTime? managerReviewedAt, @JsonKey(name: 'manager_rejection_reason')  String? managerRejectionReason, @JsonKey(name: 'security_reviewed_by')  String? securityReviewedBy, @JsonKey(name: 'security_reviewed_at')  DateTime? securityReviewedAt, @JsonKey(name: 'security_rejection_reason')  String? securityRejectionReason, @JsonKey(name: 'move_in_final_approved_by')  String? moveInFinalApprovedBy, @JsonKey(name: 'move_in_final_approved_at')  DateTime? moveInFinalApprovedAt, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'co_occupants')  List<LeaseCoOccupant> coOccupants,  List<LeaseVehicle> vehicles)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaseMovement() when $default != null:
return $default(_that.id,_that.leaseId,_that.movementType,_that.status,_that.requestedBy,_that.requestedAt,_that.invitedAt,_that.onboardingSubmittedAt,_that.leaseReviewedAt,_that.rulesAccepted,_that.hasVehicle,_that.accessCardsCount,_that.preferredMoveInAt,_that.moveInDetailsSubmittedAt,_that.managerReviewedBy,_that.managerReviewedAt,_that.managerRejectionReason,_that.securityReviewedBy,_that.securityReviewedAt,_that.securityRejectionReason,_that.moveInFinalApprovedBy,_that.moveInFinalApprovedAt,_that.completedAt,_that.createdAt,_that.updatedAt,_that.coOccupants,_that.vehicles);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'lease_id')  String leaseId, @JsonKey(name: 'movement_type')  LeaseMovementType movementType,  LeaseMovementStatus status, @JsonKey(name: 'requested_by')  String requestedBy, @JsonKey(name: 'requested_at')  DateTime requestedAt, @JsonKey(name: 'invited_at')  DateTime? invitedAt, @JsonKey(name: 'onboarding_submitted_at')  DateTime? onboardingSubmittedAt, @JsonKey(name: 'lease_reviewed_at')  DateTime? leaseReviewedAt, @JsonKey(name: 'rules_accepted')  bool rulesAccepted, @JsonKey(name: 'has_vehicle')  bool hasVehicle, @JsonKey(name: 'access_cards_count')  int? accessCardsCount, @JsonKey(name: 'preferred_move_in_at')  DateTime? preferredMoveInAt, @JsonKey(name: 'move_in_details_submitted_at')  DateTime? moveInDetailsSubmittedAt, @JsonKey(name: 'manager_reviewed_by')  String? managerReviewedBy, @JsonKey(name: 'manager_reviewed_at')  DateTime? managerReviewedAt, @JsonKey(name: 'manager_rejection_reason')  String? managerRejectionReason, @JsonKey(name: 'security_reviewed_by')  String? securityReviewedBy, @JsonKey(name: 'security_reviewed_at')  DateTime? securityReviewedAt, @JsonKey(name: 'security_rejection_reason')  String? securityRejectionReason, @JsonKey(name: 'move_in_final_approved_by')  String? moveInFinalApprovedBy, @JsonKey(name: 'move_in_final_approved_at')  DateTime? moveInFinalApprovedAt, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'co_occupants')  List<LeaseCoOccupant> coOccupants,  List<LeaseVehicle> vehicles)  $default,) {final _that = this;
switch (_that) {
case _LeaseMovement():
return $default(_that.id,_that.leaseId,_that.movementType,_that.status,_that.requestedBy,_that.requestedAt,_that.invitedAt,_that.onboardingSubmittedAt,_that.leaseReviewedAt,_that.rulesAccepted,_that.hasVehicle,_that.accessCardsCount,_that.preferredMoveInAt,_that.moveInDetailsSubmittedAt,_that.managerReviewedBy,_that.managerReviewedAt,_that.managerRejectionReason,_that.securityReviewedBy,_that.securityReviewedAt,_that.securityRejectionReason,_that.moveInFinalApprovedBy,_that.moveInFinalApprovedAt,_that.completedAt,_that.createdAt,_that.updatedAt,_that.coOccupants,_that.vehicles);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'lease_id')  String leaseId, @JsonKey(name: 'movement_type')  LeaseMovementType movementType,  LeaseMovementStatus status, @JsonKey(name: 'requested_by')  String requestedBy, @JsonKey(name: 'requested_at')  DateTime requestedAt, @JsonKey(name: 'invited_at')  DateTime? invitedAt, @JsonKey(name: 'onboarding_submitted_at')  DateTime? onboardingSubmittedAt, @JsonKey(name: 'lease_reviewed_at')  DateTime? leaseReviewedAt, @JsonKey(name: 'rules_accepted')  bool rulesAccepted, @JsonKey(name: 'has_vehicle')  bool hasVehicle, @JsonKey(name: 'access_cards_count')  int? accessCardsCount, @JsonKey(name: 'preferred_move_in_at')  DateTime? preferredMoveInAt, @JsonKey(name: 'move_in_details_submitted_at')  DateTime? moveInDetailsSubmittedAt, @JsonKey(name: 'manager_reviewed_by')  String? managerReviewedBy, @JsonKey(name: 'manager_reviewed_at')  DateTime? managerReviewedAt, @JsonKey(name: 'manager_rejection_reason')  String? managerRejectionReason, @JsonKey(name: 'security_reviewed_by')  String? securityReviewedBy, @JsonKey(name: 'security_reviewed_at')  DateTime? securityReviewedAt, @JsonKey(name: 'security_rejection_reason')  String? securityRejectionReason, @JsonKey(name: 'move_in_final_approved_by')  String? moveInFinalApprovedBy, @JsonKey(name: 'move_in_final_approved_at')  DateTime? moveInFinalApprovedAt, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'co_occupants')  List<LeaseCoOccupant> coOccupants,  List<LeaseVehicle> vehicles)?  $default,) {final _that = this;
switch (_that) {
case _LeaseMovement() when $default != null:
return $default(_that.id,_that.leaseId,_that.movementType,_that.status,_that.requestedBy,_that.requestedAt,_that.invitedAt,_that.onboardingSubmittedAt,_that.leaseReviewedAt,_that.rulesAccepted,_that.hasVehicle,_that.accessCardsCount,_that.preferredMoveInAt,_that.moveInDetailsSubmittedAt,_that.managerReviewedBy,_that.managerReviewedAt,_that.managerRejectionReason,_that.securityReviewedBy,_that.securityReviewedAt,_that.securityRejectionReason,_that.moveInFinalApprovedBy,_that.moveInFinalApprovedAt,_that.completedAt,_that.createdAt,_that.updatedAt,_that.coOccupants,_that.vehicles);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _LeaseMovement implements LeaseMovement {
  const _LeaseMovement({required this.id, @JsonKey(name: 'lease_id') required this.leaseId, @JsonKey(name: 'movement_type') required this.movementType, this.status = LeaseMovementStatus.notStarted, @JsonKey(name: 'requested_by') required this.requestedBy, @JsonKey(name: 'requested_at') required this.requestedAt, @JsonKey(name: 'invited_at') this.invitedAt, @JsonKey(name: 'onboarding_submitted_at') this.onboardingSubmittedAt, @JsonKey(name: 'lease_reviewed_at') this.leaseReviewedAt, @JsonKey(name: 'rules_accepted') this.rulesAccepted = false, @JsonKey(name: 'has_vehicle') this.hasVehicle = false, @JsonKey(name: 'access_cards_count') this.accessCardsCount, @JsonKey(name: 'preferred_move_in_at') this.preferredMoveInAt, @JsonKey(name: 'move_in_details_submitted_at') this.moveInDetailsSubmittedAt, @JsonKey(name: 'manager_reviewed_by') this.managerReviewedBy, @JsonKey(name: 'manager_reviewed_at') this.managerReviewedAt, @JsonKey(name: 'manager_rejection_reason') this.managerRejectionReason, @JsonKey(name: 'security_reviewed_by') this.securityReviewedBy, @JsonKey(name: 'security_reviewed_at') this.securityReviewedAt, @JsonKey(name: 'security_rejection_reason') this.securityRejectionReason, @JsonKey(name: 'move_in_final_approved_by') this.moveInFinalApprovedBy, @JsonKey(name: 'move_in_final_approved_at') this.moveInFinalApprovedAt, @JsonKey(name: 'completed_at') this.completedAt, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'co_occupants')  List<LeaseCoOccupant> coOccupants = const [],  List<LeaseVehicle> vehicles = const []}): _coOccupants = coOccupants,_vehicles = vehicles;
  factory _LeaseMovement.fromJson(Map<String, dynamic> json) => _$LeaseMovementFromJson(json);

@override final  String id;
@override@JsonKey(name: 'lease_id') final  String leaseId;
@override@JsonKey(name: 'movement_type') final  LeaseMovementType movementType;
@override@JsonKey() final  LeaseMovementStatus status;
@override@JsonKey(name: 'requested_by') final  String requestedBy;
@override@JsonKey(name: 'requested_at') final  DateTime requestedAt;
@override@JsonKey(name: 'invited_at') final  DateTime? invitedAt;
@override@JsonKey(name: 'onboarding_submitted_at') final  DateTime? onboardingSubmittedAt;
@override@JsonKey(name: 'lease_reviewed_at') final  DateTime? leaseReviewedAt;
@override@JsonKey(name: 'rules_accepted') final  bool rulesAccepted;
@override@JsonKey(name: 'has_vehicle') final  bool hasVehicle;
@override@JsonKey(name: 'access_cards_count') final  int? accessCardsCount;
@override@JsonKey(name: 'preferred_move_in_at') final  DateTime? preferredMoveInAt;
@override@JsonKey(name: 'move_in_details_submitted_at') final  DateTime? moveInDetailsSubmittedAt;
@override@JsonKey(name: 'manager_reviewed_by') final  String? managerReviewedBy;
@override@JsonKey(name: 'manager_reviewed_at') final  DateTime? managerReviewedAt;
@override@JsonKey(name: 'manager_rejection_reason') final  String? managerRejectionReason;
@override@JsonKey(name: 'security_reviewed_by') final  String? securityReviewedBy;
@override@JsonKey(name: 'security_reviewed_at') final  DateTime? securityReviewedAt;
@override@JsonKey(name: 'security_rejection_reason') final  String? securityRejectionReason;
@override@JsonKey(name: 'move_in_final_approved_by') final  String? moveInFinalApprovedBy;
@override@JsonKey(name: 'move_in_final_approved_at') final  DateTime? moveInFinalApprovedAt;
@override@JsonKey(name: 'completed_at') final  DateTime? completedAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
 final  List<LeaseCoOccupant> _coOccupants;
@override@JsonKey(name: 'co_occupants') List<LeaseCoOccupant> get coOccupants {
  if (_coOccupants is EqualUnmodifiableListView) return _coOccupants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_coOccupants);
}

 final  List<LeaseVehicle> _vehicles;
@override@JsonKey() List<LeaseVehicle> get vehicles {
  if (_vehicles is EqualUnmodifiableListView) return _vehicles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_vehicles);
}


/// Create a copy of LeaseMovement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaseMovementCopyWith<_LeaseMovement> get copyWith => __$LeaseMovementCopyWithImpl<_LeaseMovement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaseMovementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaseMovement&&(identical(other.id, id) || other.id == id)&&(identical(other.leaseId, leaseId) || other.leaseId == leaseId)&&(identical(other.movementType, movementType) || other.movementType == movementType)&&(identical(other.status, status) || other.status == status)&&(identical(other.requestedBy, requestedBy) || other.requestedBy == requestedBy)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.invitedAt, invitedAt) || other.invitedAt == invitedAt)&&(identical(other.onboardingSubmittedAt, onboardingSubmittedAt) || other.onboardingSubmittedAt == onboardingSubmittedAt)&&(identical(other.leaseReviewedAt, leaseReviewedAt) || other.leaseReviewedAt == leaseReviewedAt)&&(identical(other.rulesAccepted, rulesAccepted) || other.rulesAccepted == rulesAccepted)&&(identical(other.hasVehicle, hasVehicle) || other.hasVehicle == hasVehicle)&&(identical(other.accessCardsCount, accessCardsCount) || other.accessCardsCount == accessCardsCount)&&(identical(other.preferredMoveInAt, preferredMoveInAt) || other.preferredMoveInAt == preferredMoveInAt)&&(identical(other.moveInDetailsSubmittedAt, moveInDetailsSubmittedAt) || other.moveInDetailsSubmittedAt == moveInDetailsSubmittedAt)&&(identical(other.managerReviewedBy, managerReviewedBy) || other.managerReviewedBy == managerReviewedBy)&&(identical(other.managerReviewedAt, managerReviewedAt) || other.managerReviewedAt == managerReviewedAt)&&(identical(other.managerRejectionReason, managerRejectionReason) || other.managerRejectionReason == managerRejectionReason)&&(identical(other.securityReviewedBy, securityReviewedBy) || other.securityReviewedBy == securityReviewedBy)&&(identical(other.securityReviewedAt, securityReviewedAt) || other.securityReviewedAt == securityReviewedAt)&&(identical(other.securityRejectionReason, securityRejectionReason) || other.securityRejectionReason == securityRejectionReason)&&(identical(other.moveInFinalApprovedBy, moveInFinalApprovedBy) || other.moveInFinalApprovedBy == moveInFinalApprovedBy)&&(identical(other.moveInFinalApprovedAt, moveInFinalApprovedAt) || other.moveInFinalApprovedAt == moveInFinalApprovedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.coOccupants, _coOccupants)&&const DeepCollectionEquality().equals(other.vehicles, _vehicles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,leaseId,movementType,status,requestedBy,requestedAt,invitedAt,onboardingSubmittedAt,leaseReviewedAt,rulesAccepted,hasVehicle,accessCardsCount,preferredMoveInAt,moveInDetailsSubmittedAt,managerReviewedBy,managerReviewedAt,managerRejectionReason,securityReviewedBy,securityReviewedAt,securityRejectionReason,moveInFinalApprovedBy,moveInFinalApprovedAt,completedAt,createdAt,updatedAt,const DeepCollectionEquality().hash(_coOccupants),const DeepCollectionEquality().hash(_vehicles)]);
}

@override
String toString() {
    return 'LeaseMovement(id: $id, leaseId: $leaseId, movementType: $movementType, status: $status, requestedBy: $requestedBy, requestedAt: $requestedAt, invitedAt: $invitedAt, onboardingSubmittedAt: $onboardingSubmittedAt, leaseReviewedAt: $leaseReviewedAt, rulesAccepted: $rulesAccepted, hasVehicle: $hasVehicle, accessCardsCount: $accessCardsCount, preferredMoveInAt: $preferredMoveInAt, moveInDetailsSubmittedAt: $moveInDetailsSubmittedAt, managerReviewedBy: $managerReviewedBy, managerReviewedAt: $managerReviewedAt, managerRejectionReason: $managerRejectionReason, securityReviewedBy: $securityReviewedBy, securityReviewedAt: $securityReviewedAt, securityRejectionReason: $securityRejectionReason, moveInFinalApprovedBy: $moveInFinalApprovedBy, moveInFinalApprovedAt: $moveInFinalApprovedAt, completedAt: $completedAt, createdAt: $createdAt, updatedAt: $updatedAt, coOccupants: $coOccupants, vehicles: $vehicles)';
}


}

/// @nodoc
abstract mixin class _$LeaseMovementCopyWith<$Res> implements $LeaseMovementCopyWith<$Res> {
  factory _$LeaseMovementCopyWith(_LeaseMovement value, $Res Function(_LeaseMovement) _then) = __$LeaseMovementCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'lease_id') String leaseId,@JsonKey(name: 'movement_type') LeaseMovementType movementType, LeaseMovementStatus status,@JsonKey(name: 'requested_by') String requestedBy,@JsonKey(name: 'requested_at') DateTime requestedAt,@JsonKey(name: 'invited_at') DateTime? invitedAt,@JsonKey(name: 'onboarding_submitted_at') DateTime? onboardingSubmittedAt,@JsonKey(name: 'lease_reviewed_at') DateTime? leaseReviewedAt,@JsonKey(name: 'rules_accepted') bool rulesAccepted,@JsonKey(name: 'has_vehicle') bool hasVehicle,@JsonKey(name: 'access_cards_count') int? accessCardsCount,@JsonKey(name: 'preferred_move_in_at') DateTime? preferredMoveInAt,@JsonKey(name: 'move_in_details_submitted_at') DateTime? moveInDetailsSubmittedAt,@JsonKey(name: 'manager_reviewed_by') String? managerReviewedBy,@JsonKey(name: 'manager_reviewed_at') DateTime? managerReviewedAt,@JsonKey(name: 'manager_rejection_reason') String? managerRejectionReason,@JsonKey(name: 'security_reviewed_by') String? securityReviewedBy,@JsonKey(name: 'security_reviewed_at') DateTime? securityReviewedAt,@JsonKey(name: 'security_rejection_reason') String? securityRejectionReason,@JsonKey(name: 'move_in_final_approved_by') String? moveInFinalApprovedBy,@JsonKey(name: 'move_in_final_approved_at') DateTime? moveInFinalApprovedAt,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'co_occupants') List<LeaseCoOccupant> coOccupants, List<LeaseVehicle> vehicles
});




}
/// @nodoc
class __$LeaseMovementCopyWithImpl<$Res>
    implements _$LeaseMovementCopyWith<$Res> {
  __$LeaseMovementCopyWithImpl(this._self, this._then);

  final _LeaseMovement _self;
  final $Res Function(_LeaseMovement) _then;

/// Create a copy of LeaseMovement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? leaseId = null,Object? movementType = null,Object? status = null,Object? requestedBy = null,Object? requestedAt = null,Object? invitedAt = freezed,Object? onboardingSubmittedAt = freezed,Object? leaseReviewedAt = freezed,Object? rulesAccepted = null,Object? hasVehicle = null,Object? accessCardsCount = freezed,Object? preferredMoveInAt = freezed,Object? moveInDetailsSubmittedAt = freezed,Object? managerReviewedBy = freezed,Object? managerReviewedAt = freezed,Object? managerRejectionReason = freezed,Object? securityReviewedBy = freezed,Object? securityReviewedAt = freezed,Object? securityRejectionReason = freezed,Object? moveInFinalApprovedBy = freezed,Object? moveInFinalApprovedAt = freezed,Object? completedAt = freezed,Object? createdAt = null,Object? updatedAt = null,Object? coOccupants = null,Object? vehicles = null,}) {
  return _then(_LeaseMovement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,leaseId: null == leaseId ? _self.leaseId : leaseId // ignore: cast_nullable_to_non_nullable
as String,movementType: null == movementType ? _self.movementType : movementType // ignore: cast_nullable_to_non_nullable
as LeaseMovementType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeaseMovementStatus,requestedBy: null == requestedBy ? _self.requestedBy : requestedBy // ignore: cast_nullable_to_non_nullable
as String,requestedAt: null == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime,invitedAt: freezed == invitedAt ? _self.invitedAt : invitedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,onboardingSubmittedAt: freezed == onboardingSubmittedAt ? _self.onboardingSubmittedAt : onboardingSubmittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,leaseReviewedAt: freezed == leaseReviewedAt ? _self.leaseReviewedAt : leaseReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rulesAccepted: null == rulesAccepted ? _self.rulesAccepted : rulesAccepted // ignore: cast_nullable_to_non_nullable
as bool,hasVehicle: null == hasVehicle ? _self.hasVehicle : hasVehicle // ignore: cast_nullable_to_non_nullable
as bool,accessCardsCount: freezed == accessCardsCount ? _self.accessCardsCount : accessCardsCount // ignore: cast_nullable_to_non_nullable
as int?,preferredMoveInAt: freezed == preferredMoveInAt ? _self.preferredMoveInAt : preferredMoveInAt // ignore: cast_nullable_to_non_nullable
as DateTime?,moveInDetailsSubmittedAt: freezed == moveInDetailsSubmittedAt ? _self.moveInDetailsSubmittedAt : moveInDetailsSubmittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,managerReviewedBy: freezed == managerReviewedBy ? _self.managerReviewedBy : managerReviewedBy // ignore: cast_nullable_to_non_nullable
as String?,managerReviewedAt: freezed == managerReviewedAt ? _self.managerReviewedAt : managerReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,managerRejectionReason: freezed == managerRejectionReason ? _self.managerRejectionReason : managerRejectionReason // ignore: cast_nullable_to_non_nullable
as String?,securityReviewedBy: freezed == securityReviewedBy ? _self.securityReviewedBy : securityReviewedBy // ignore: cast_nullable_to_non_nullable
as String?,securityReviewedAt: freezed == securityReviewedAt ? _self.securityReviewedAt : securityReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,securityRejectionReason: freezed == securityRejectionReason ? _self.securityRejectionReason : securityRejectionReason // ignore: cast_nullable_to_non_nullable
as String?,moveInFinalApprovedBy: freezed == moveInFinalApprovedBy ? _self.moveInFinalApprovedBy : moveInFinalApprovedBy // ignore: cast_nullable_to_non_nullable
as String?,moveInFinalApprovedAt: freezed == moveInFinalApprovedAt ? _self.moveInFinalApprovedAt : moveInFinalApprovedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,coOccupants: null == coOccupants ? _self._coOccupants : coOccupants // ignore: cast_nullable_to_non_nullable
as List<LeaseCoOccupant>,vehicles: null == vehicles ? _self._vehicles : vehicles // ignore: cast_nullable_to_non_nullable
as List<LeaseVehicle>,
  ));
}


}

// dart format on
