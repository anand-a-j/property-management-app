part of 'lease_renewal_bloc.dart';

abstract class LeaseRenewalEvent extends Equatable {
  const LeaseRenewalEvent();

  @override
  List<Object?> get props => [];
}

class LoadLeaseRenewal extends LeaseRenewalEvent {
  final String leaseId;

  const LoadLeaseRenewal({required this.leaseId});

  @override
  List<Object?> get props => [leaseId];
}

class InitiateRenewalProposal extends LeaseRenewalEvent {
  final String leaseId;
  final String managerId;
  final double proposedRent;
  final String? proposalNotes;

  const InitiateRenewalProposal({
    required this.leaseId,
    required this.managerId,
    required this.proposedRent,
    this.proposalNotes,
  });

  @override
  List<Object?> get props => [leaseId, managerId, proposedRent, proposalNotes];
}

class RecordTenantRenewalDecision extends LeaseRenewalEvent {
  final String renewalId;
  final String leaseId;
  final String residentId;
  final String decision; // 'renew' | 'move_out'
  final String? reason;

  const RecordTenantRenewalDecision({
    required this.renewalId,
    required this.leaseId,
    required this.residentId,
    required this.decision,
    this.reason,
  });

  @override
  List<Object?> get props => [renewalId, leaseId, residentId, decision, reason];
}

class PrepareRenewalTerms extends LeaseRenewalEvent {
  final String renewalId;
  final String currentLeaseId;
  final String managerId;
  final String leaseNumber;
  final DateTime startDate;
  final DateTime endDate;
  final double annualRent;
  final double securityDeposit;
  final String paymentFrequency;
  final int numberOfCheques;
  final String? description;
  final String? leaseUrl;

  const PrepareRenewalTerms({
    required this.renewalId,
    required this.currentLeaseId,
    required this.managerId,
    required this.leaseNumber,
    required this.startDate,
    required this.endDate,
    required this.annualRent,
    required this.securityDeposit,
    required this.paymentFrequency,
    required this.numberOfCheques,
    this.description,
    this.leaseUrl,
  });

  @override
  List<Object?> get props => [
    renewalId,
    currentLeaseId,
    managerId,
    leaseNumber,
    startDate,
    endDate,
    annualRent,
    securityDeposit,
    paymentFrequency,
    numberOfCheques,
    description,
    leaseUrl,
  ];
}

class SubmitTenantRenewalAcceptance extends LeaseRenewalEvent {
  final String renewalId;
  final String currentLeaseId;
  final String residentId;
  final String chequeNumber;
  final String chequeBankName;
  final DateTime chequeDate;
  final double chequeAmount;
  final String? chequeCopyPath;

  const SubmitTenantRenewalAcceptance({
    required this.renewalId,
    required this.currentLeaseId,
    required this.residentId,
    required this.chequeNumber,
    required this.chequeBankName,
    required this.chequeDate,
    required this.chequeAmount,
    this.chequeCopyPath,
  });

  @override
  List<Object?> get props => [
    renewalId,
    currentLeaseId,
    residentId,
    chequeNumber,
    chequeBankName,
    chequeDate,
    chequeAmount,
    chequeCopyPath,
  ];
}

class ActivateRenewalLease extends LeaseRenewalEvent {
  final String renewalId;
  final String currentLeaseId;
  final String managerId;
  final bool activateImmediately;

  const ActivateRenewalLease({
    required this.renewalId,
    required this.currentLeaseId,
    required this.managerId,
    this.activateImmediately = false,
  });

  @override
  List<Object?> get props => [
    renewalId,
    currentLeaseId,
    managerId,
    activateImmediately,
  ];
}

class CancelLeaseRenewal extends LeaseRenewalEvent {
  final String renewalId;
  final String leaseId;
  final String orgId;
  final String managerId;
  final String? reason;

  const CancelLeaseRenewal({
    required this.renewalId,
    required this.leaseId,
    required this.orgId,
    required this.managerId,
    this.reason,
  });

  @override
  List<Object?> get props => [renewalId, leaseId, orgId, managerId, reason];
}
