import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:naseem/core/enum/lease_move_out_status.dart';
import 'package:naseem/core/enum/lease_movement_status.dart';
import 'package:naseem/core/enum/lease_renewal_status.dart';
import 'package:naseem/core/enum/lease_status.dart';

part 'resident_lease_details.freezed.dart';
part 'resident_lease_details.g.dart';

@freezed
abstract class ResidentLeaseDetails with _$ResidentLeaseDetails {
  const factory ResidentLeaseDetails({
    @JsonKey(name: 'lease_id') required String leaseId,

    @JsonKey(name: 'lease_number') required String leaseNumber,
    @JsonKey(name: 'lease_url') String? leaseUrl,

    @JsonKey(name: 'resident_id') required String residentId,

    @JsonKey(name: 'previous_lease_id') String? previousLeaseId,

    @JsonKey(name: 'lease_status') required LeaseStatus leaseStatus,

    @JsonKey(name: 'start_date') required DateTime startDate,

    @JsonKey(name: 'end_date') required DateTime endDate,

    @JsonKey(name: 'annual_rent') required double annualRent,

    @JsonKey(name: 'security_deposit') required double securityDeposit,

    @JsonKey(name: 'payment_frequency') required String paymentFrequency,

    @JsonKey(name: 'number_of_cheques') required int numberOfCheques,

    @JsonKey(name: 'lease_description') String? leaseDescription,

    @JsonKey(name: 'unit_id') required String unitId,

    @JsonKey(name: 'unit_name') required String unitName,

    @JsonKey(name: 'community_id') required String communityId,

    @JsonKey(name: 'community_name') required String communityName,

    @JsonKey(name: 'move_in_id') String? moveInId,

    @JsonKey(name: 'move_in_status') LeaseMovementStatus? moveInStatus,

    @JsonKey(name: 'manager_rejection_reason') String? managerRejectionReason,

    @JsonKey(name: 'onboarding_submitted_at') DateTime? onboardingSubmittedAt,

    @JsonKey(name: 'preferred_move_in_at') DateTime? preferredMoveInAt,

    @JsonKey(name: 'move_in_details_submitted_at')
    DateTime? moveInDetailsSubmittedAt,

    // Renewal workflow state
    @JsonKey(name: 'active_renewal_id') String? activeRenewalId,

    @JsonKey(name: 'active_renewal_status')
    LeaseRenewalStatus? activeRenewalStatus,

    @JsonKey(name: 'renewal_proposed_rent') double? renewalProposedRent,

    @JsonKey(name: 'renewal_confirmation_deadline')
    DateTime? renewalConfirmationDeadline,

    @JsonKey(name: 'renewal_new_lease_id') String? renewalNewLeaseId,

    // Move-out workflow state
    @JsonKey(name: 'active_move_out_id') String? activeMoveOutId,

    @JsonKey(name: 'active_move_out_status')
    LeaseMoveOutStatus? activeMoveOutStatus,
  }) = _ResidentLeaseDetails;

  factory ResidentLeaseDetails.fromJson(Map<String, dynamic> json) =>
      _$ResidentLeaseDetailsFromJson(json);
}

extension ResidentLeaseDetailsX on ResidentLeaseDetails {
  LeaseStatus get effectiveLeaseStatus =>
      leaseStatus.effectiveForEndDate(endDate);

  /// Resident should complete or update the onboarding tabs.
  bool get needsOnboarding =>
      leaseStatus == LeaseStatus.awaitingMoveIn &&
      (moveInStatus == null ||
          moveInStatus == LeaseMovementStatus.notStarted ||
          moveInStatus == LeaseMovementStatus.inProgress ||
          moveInStatus == LeaseMovementStatus.rejected);

  /// Resident completed onboarding and is waiting for manager verification.
  bool get isWaitingForManagerApproval =>
      leaseStatus == LeaseStatus.awaitingMoveIn &&
      moveInStatus == LeaseMovementStatus.submitted;

  /// Manager approved onboarding (lease is active), resident now fills vehicles/keys/move-in date.
  bool get needsMoveInDetails =>
      leaseStatus == LeaseStatus.active &&
      moveInStatus == LeaseMovementStatus.approved &&
      moveInDetailsSubmittedAt == null;

  /// Resident has submitted move-in details (or completed move-in) and can use the full active dashboard.
  bool get isMoveInScheduledOrCompleted =>
      leaseStatus == LeaseStatus.active &&
      (moveInStatus == LeaseMovementStatus.completed ||
          moveInStatus == LeaseMovementStatus.securityApproved ||
          (moveInStatus == LeaseMovementStatus.approved &&
              moveInDetailsSubmittedAt != null));

  /// Security check-in is done; waiting for final manager approval to complete move-in.
  bool get isAwaitingFinalMoveInApproval =>
      leaseStatus == LeaseStatus.active &&
      moveInStatus == LeaseMovementStatus.securityApproved;

  /// Manager sent a renewal proposal awaiting tenant Renew / Move-Out decision.
  bool get hasPendingRenewalDecision =>
      activeRenewalId != null &&
      (activeRenewalStatus == LeaseRenewalStatus.proposalSent ||
          activeRenewalStatus == LeaseRenewalStatus.responseOverdue);

  /// Manager shared new renewal lease terms awaiting tenant review, acceptance & cheque.
  bool get hasRenewalTermsToAccept =>
      activeRenewalId != null &&
      activeRenewalStatus == LeaseRenewalStatus.termsShared;

  /// Any active renewal workflow on this lease.
  bool get hasActiveRenewal =>
      activeRenewalId != null && (activeRenewalStatus?.isInProgress ?? false);

  /// Active move-out process in progress.
  bool get hasActiveMoveOut =>
      activeMoveOutId != null &&
      activeMoveOutStatus != null &&
      activeMoveOutStatus != LeaseMoveOutStatus.completed &&
      activeMoveOutStatus != LeaseMoveOutStatus.cancelled;
}
