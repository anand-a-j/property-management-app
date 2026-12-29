part of 'lease_movement_bloc.dart';

abstract class LeaseMovementEvent extends Equatable {
  const LeaseMovementEvent();

  @override
  List<Object?> get props => [];
}

class FetchMovementsEvent extends LeaseMovementEvent {
  final String leaseId;

  const FetchMovementsEvent({required this.leaseId});

  @override
  List<Object?> get props => [leaseId];
}

class FetchMovementByIdEvent extends LeaseMovementEvent {
  final String movementId;

  const FetchMovementByIdEvent({required this.movementId});

  @override
  List<Object?> get props => [movementId];
}

class ApproveOnboardingByManagerEvent extends LeaseMovementEvent {
  final String movementId;
  final String managerId;

  const ApproveOnboardingByManagerEvent({
    required this.movementId,
    required this.managerId,
  });

  @override
  List<Object?> get props => [movementId, managerId];
}

class RejectOnboardingByManagerEvent extends LeaseMovementEvent {
  final String movementId;
  final String leaseId;
  final String managerId;
  final String reason;

  const RejectOnboardingByManagerEvent({
    required this.movementId,
    required this.leaseId,
    required this.managerId,
    required this.reason,
  });

  @override
  List<Object?> get props => [movementId, leaseId, managerId, reason];
}

class CreateMoveOutEvent extends LeaseMovementEvent {
  final String leaseId;
  final String requestedBy;

  const CreateMoveOutEvent({
    required this.leaseId,
    required this.requestedBy,
  });

  @override
  List<Object?> get props => [leaseId, requestedBy];
}

class ApproveMoveOutByManagerEvent extends LeaseMovementEvent {
  final String movementId;
  final String managerId;

  const ApproveMoveOutByManagerEvent({
    required this.movementId,
    required this.managerId,
  });

  @override
  List<Object?> get props => [movementId, managerId];
}

class CompleteMovementBySecurityEvent extends LeaseMovementEvent {
  final String movementId;
  final String securityId;

  const CompleteMovementBySecurityEvent({
    required this.movementId,
    required this.securityId,
  });

  @override
  List<Object?> get props => [movementId, securityId];
}

class CompleteMoveInByManagerEvent extends LeaseMovementEvent {
  final String movementId;
  final String managerId;

  const CompleteMoveInByManagerEvent({
    required this.movementId,
    required this.managerId,
  });

  @override
  List<Object?> get props => [movementId, managerId];
}

class RejectMovementBySecurityEvent extends LeaseMovementEvent {
  final String movementId;
  final String securityId;
  final String reason;

  const RejectMovementBySecurityEvent({
    required this.movementId,
    required this.securityId,
    required this.reason,
  });

  @override
  List<Object?> get props => [movementId, securityId, reason];
}
