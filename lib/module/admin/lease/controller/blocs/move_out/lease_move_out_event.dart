part of 'lease_move_out_bloc.dart';

abstract class LeaseMoveOutEvent extends Equatable {
  const LeaseMoveOutEvent();

  @override
  List<Object?> get props => [];
}

class LoadLeaseMoveOut extends LeaseMoveOutEvent {
  final String leaseId;

  const LoadLeaseMoveOut({required this.leaseId});

  @override
  List<Object?> get props => [leaseId];
}

class InitiateLeaseMoveOut extends LeaseMoveOutEvent {
  final String leaseId;
  final String actorId;
  final String? reason;

  const InitiateLeaseMoveOut({
    required this.leaseId,
    required this.actorId,
    this.reason,
  });

  @override
  List<Object?> get props => [leaseId, actorId, reason];
}

class SaveMoveOutInspection extends LeaseMoveOutEvent {
  final String moveOutId;
  final String leaseId;
  final String orgId;
  final String managerId;
  final DateTime inspectionDate;
  final String inspectorName;
  final bool damageFound;
  final String? damageDescription;
  final bool allKeysAndAccessItemsReturned;
  final String? inspectionReportPath;
  final List<String> inspectionPhotoPaths;
  final bool markCompleted;

  const SaveMoveOutInspection({
    required this.moveOutId,
    required this.leaseId,
    required this.orgId,
    required this.managerId,
    required this.inspectionDate,
    required this.inspectorName,
    required this.damageFound,
    this.damageDescription,
    required this.allKeysAndAccessItemsReturned,
    this.inspectionReportPath,
    this.inspectionPhotoPaths = const [],
    this.markCompleted = true,
  });

  @override
  List<Object?> get props => [
    moveOutId,
    leaseId,
    orgId,
    managerId,
    inspectionDate,
    inspectorName,
    damageFound,
    damageDescription,
    allKeysAndAccessItemsReturned,
    inspectionReportPath,
    inspectionPhotoPaths,
    markCompleted,
  ];
}

class SaveMoveOutDepositSettlement extends LeaseMoveOutEvent {
  final String moveOutId;
  final String leaseId;
  final String orgId;
  final String managerId;
  final double securityDepositAmount;
  final double deductionsAmount;
  final String? deductionsNotes;
  final double outstandingDuesAmount;
  final DepositRefundStatus refundStatus;
  final String? refundReference;
  final LeaseMoveOutStatus? currentStatus;

  const SaveMoveOutDepositSettlement({
    required this.moveOutId,
    required this.leaseId,
    required this.orgId,
    required this.managerId,
    required this.securityDepositAmount,
    required this.deductionsAmount,
    this.deductionsNotes,
    required this.outstandingDuesAmount,
    required this.refundStatus,
    this.refundReference,
    this.currentStatus,
  });

  @override
  List<Object?> get props => [
    moveOutId,
    leaseId,
    orgId,
    managerId,
    securityDepositAmount,
    deductionsAmount,
    deductionsNotes,
    outstandingDuesAmount,
    refundStatus,
    refundReference,
    currentStatus,
  ];
}

class CompleteMoveOutAndClose extends LeaseMoveOutEvent {
  final String moveOutId;
  final String leaseId;
  final String managerId;

  const CompleteMoveOutAndClose({
    required this.moveOutId,
    required this.leaseId,
    required this.managerId,
  });

  @override
  List<Object?> get props => [moveOutId, leaseId, managerId];
}
