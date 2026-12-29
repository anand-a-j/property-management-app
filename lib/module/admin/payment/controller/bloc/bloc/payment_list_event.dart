part of 'payment_list_bloc.dart';

abstract class PaymentListEvent extends Equatable {
  const PaymentListEvent();

  @override
  List<Object?> get props => [];
}

class FetchPaymentsEvent extends PaymentListEvent {
  final String orgId;
  final String? leaseId;
  final String? residentId;

  const FetchPaymentsEvent({
    required this.orgId,
    this.leaseId,
    this.residentId,
  });

  @override
  List<Object?> get props => [orgId, leaseId, residentId];
}

class LoadMorePayments extends PaymentListEvent {
  final String orgId;
  final String? leaseId;
  final String? residentId;

  const LoadMorePayments({required this.orgId, this.leaseId, this.residentId});

  @override
  List<Object?> get props => [orgId, leaseId, residentId];
}
