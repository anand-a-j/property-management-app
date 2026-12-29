part of 'lease_movement_bloc.dart';

abstract class LeaseMovementState extends Equatable {
  const LeaseMovementState();

  @override
  List<Object?> get props => [];
}

class LeaseMovementInitial extends LeaseMovementState {
  const LeaseMovementInitial();
}

class LeaseMovementLoading extends LeaseMovementState {
  const LeaseMovementLoading();
}

class LeaseMovementsLoaded extends LeaseMovementState {
  final List<LeaseMovement> movements;

  const LeaseMovementsLoaded({required this.movements});

  @override
  List<Object?> get props => [movements];
}

class LeaseMovementDetailLoaded extends LeaseMovementState {
  final LeaseMovement movement;

  const LeaseMovementDetailLoaded({required this.movement});

  @override
  List<Object?> get props => [movement];
}

class LeaseMovementActionLoading extends LeaseMovementState {
  const LeaseMovementActionLoading();
}

class LeaseMovementActionSuccess extends LeaseMovementState {
  final String message;

  const LeaseMovementActionSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class LeaseMovementFailed extends LeaseMovementState {
  final String message;

  const LeaseMovementFailed({required this.message});

  @override
  List<Object?> get props => [message];
}
