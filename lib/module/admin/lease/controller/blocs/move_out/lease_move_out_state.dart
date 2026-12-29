part of 'lease_move_out_bloc.dart';

abstract class LeaseMoveOutState extends Equatable {
  const LeaseMoveOutState();

  @override
  List<Object?> get props => [];
}

class LeaseMoveOutInitial extends LeaseMoveOutState {
  const LeaseMoveOutInitial();
}

class LeaseMoveOutLoading extends LeaseMoveOutState {
  const LeaseMoveOutLoading();
}

class LeaseMoveOutLoaded extends LeaseMoveOutState {
  final LeaseMoveOut? moveOut;
  final List<LeaseLifecycleLog> logs;

  const LeaseMoveOutLoaded({this.moveOut, this.logs = const []});

  @override
  List<Object?> get props => [moveOut, logs];
}

class LeaseMoveOutActionLoading extends LeaseMoveOutState {
  final LeaseMoveOut? moveOut;
  final List<LeaseLifecycleLog> logs;

  const LeaseMoveOutActionLoading({this.moveOut, this.logs = const []});

  @override
  List<Object?> get props => [moveOut, logs];
}

class LeaseMoveOutActionSuccess extends LeaseMoveOutState {
  final String message;
  final LeaseMoveOut? moveOut;
  final List<LeaseLifecycleLog> logs;

  const LeaseMoveOutActionSuccess({
    required this.message,
    this.moveOut,
    this.logs = const [],
  });

  @override
  List<Object?> get props => [message, moveOut, logs];
}

class LeaseMoveOutFailed extends LeaseMoveOutState {
  final String message;
  final LeaseMoveOut? moveOut;
  final List<LeaseLifecycleLog> logs;

  const LeaseMoveOutFailed({
    required this.message,
    this.moveOut,
    this.logs = const [],
  });

  @override
  List<Object?> get props => [message, moveOut, logs];
}
