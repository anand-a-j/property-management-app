part of 'lease_renewal_bloc.dart';

abstract class LeaseRenewalState extends Equatable {
  const LeaseRenewalState();

  @override
  List<Object?> get props => [];
}

class LeaseRenewalInitial extends LeaseRenewalState {
  const LeaseRenewalInitial();
}

class LeaseRenewalLoading extends LeaseRenewalState {
  const LeaseRenewalLoading();
}

class LeaseRenewalLoaded extends LeaseRenewalState {
  final LeaseRenewal? renewal;
  final List<LeaseLifecycleLog> logs;

  const LeaseRenewalLoaded({this.renewal, this.logs = const []});

  @override
  List<Object?> get props => [renewal, logs];
}

class LeaseRenewalActionLoading extends LeaseRenewalState {
  final LeaseRenewal? renewal;
  final List<LeaseLifecycleLog> logs;

  const LeaseRenewalActionLoading({this.renewal, this.logs = const []});

  @override
  List<Object?> get props => [renewal, logs];
}

class LeaseRenewalActionSuccess extends LeaseRenewalState {
  final String message;
  final LeaseRenewal? renewal;
  final List<LeaseLifecycleLog> logs;

  const LeaseRenewalActionSuccess({
    required this.message,
    this.renewal,
    this.logs = const [],
  });

  @override
  List<Object?> get props => [message, renewal, logs];
}

class LeaseRenewalFailed extends LeaseRenewalState {
  final String message;
  final LeaseRenewal? renewal;
  final List<LeaseLifecycleLog> logs;

  const LeaseRenewalFailed({
    required this.message,
    this.renewal,
    this.logs = const [],
  });

  @override
  List<Object?> get props => [message, renewal, logs];
}
