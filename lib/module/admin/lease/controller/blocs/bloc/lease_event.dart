part of 'lease_bloc.dart';

abstract class LeaseEvent extends Equatable {
  const LeaseEvent();

  @override
  List<Object?> get props => [];
}

class AddLease extends LeaseEvent {
  final String orgId;
  final String unitId;
  final String residentId;
  final String leaseNumber;
  final DateTime startDate;
  final DateTime endDate;
  final double annualRent;
  final double securityDeposit;
  final String paymentFrequency;
  final int numberOfCheques;
  final String? description;
  final String status;
  final String? leaseUrl;

  const AddLease({
    required this.orgId,
    required this.unitId,
    required this.residentId,
    required this.leaseNumber,
    required this.startDate,
    required this.endDate,
    required this.annualRent,
    required this.securityDeposit,
    required this.paymentFrequency,
    required this.numberOfCheques,
    this.description,
    this.status = 'draft',
    required this.leaseUrl,
  });

  @override
  List<Object?> get props => [
    orgId,
    unitId,
    residentId,
    leaseNumber,
    startDate,
    endDate,
    annualRent,
    securityDeposit,
    paymentFrequency,
    numberOfCheques,
    description,
    status,
    leaseUrl,
  ];
}

class UpdateLease extends LeaseEvent {
  final String leaseId;
  final String? residentId;
  final String? leaseNumber;
  final DateTime? startDate;
  final DateTime? endDate;
  final double? annualRent;
  final double? securityDeposit;
  final String? paymentFrequency;
  final int? numberOfCheques;
  final String? status;
  final String? description;
  final String? leaseUrl;

  const UpdateLease({
    required this.leaseId,
    this.residentId,
    this.leaseNumber,
    this.startDate,
    this.endDate,
    this.annualRent,
    this.securityDeposit,
    this.paymentFrequency,
    this.numberOfCheques,
    this.status,
    this.description,
    required this.leaseUrl,
  });

  @override
  List<Object?> get props => [
    leaseId,
    residentId,
    leaseNumber,
    startDate,
    endDate,
    annualRent,
    securityDeposit,
    paymentFrequency,
    numberOfCheques,
    status,
    description,
    leaseUrl,
  ];
}

class DeleteLease extends LeaseEvent {
  final String leaseId;

  const DeleteLease(this.leaseId);

  @override
  List<Object?> get props => [leaseId];
}
