import '../../module/admin/lease/model/lease_movement.dart';
import '../enum/lease_movement_status.dart';
import '../enum/lease_movement_type.dart';

extension LeaseMovementX on LeaseMovement {
  bool get isMoveIn => movementType == LeaseMovementType.moveIn;

  bool get isMoveOut => movementType == LeaseMovementType.moveOut;

  /// Movement ended in rejection or cancellation.
  bool get isFailed =>
      status == LeaseMovementStatus.rejected ||
      status == LeaseMovementStatus.cancelled;

  /// Tenant can still edit and submit onboarding tabs.
  bool get canEditOnboarding =>
      isMoveIn &&
      (status == LeaseMovementStatus.notStarted ||
          status == LeaseMovementStatus.inProgress ||
          status == LeaseMovementStatus.rejected);

  /// Tenant has submitted onboarding and is waiting for manager decision.
  bool get isAwaitingManagerApproval => status == LeaseMovementStatus.submitted;

  /// Manager approved onboarding, tenant still needs to submit vehicle / keys / preferred move-in time.
  bool get needsMoveInDetails =>
      isMoveIn &&
      status == LeaseMovementStatus.approved &&
      moveInDetailsSubmittedAt == null;

  /// Ready for security staff (or manager on security's behalf) to check in / check out.
  bool get isReadyForSecurity =>
      status == LeaseMovementStatus.approved &&
      (!isMoveIn || moveInDetailsSubmittedAt != null);

  /// Security check-in is approved; waiting for final manager approval to complete move-in.
  bool get isAwaitingFinalManagerApproval =>
      isMoveIn && status == LeaseMovementStatus.securityApproved;

  bool get isCompleted => status == LeaseMovementStatus.completed;
}
