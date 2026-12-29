part of 'tenant_onboarding_bloc.dart';

abstract class TenantOnboardingState extends Equatable {
  const TenantOnboardingState();

  @override
  List<Object?> get props => [];
}

class TenantOnboardingInitial extends TenantOnboardingState {
  const TenantOnboardingInitial();
}

class TenantOnboardingLoading extends TenantOnboardingState {
  const TenantOnboardingLoading();
}

class TenantOnboardingLoaded extends TenantOnboardingState {
  final TenantOnboardingData data;

  const TenantOnboardingLoaded({required this.data});

  @override
  List<Object?> get props => [data];
}

class TenantOnboardingSaving extends TenantOnboardingState {
  final TenantOnboardingData? data;

  const TenantOnboardingSaving({this.data});

  @override
  List<Object?> get props => [data];
}

class TenantOnboardingStepSaved extends TenantOnboardingState {
  final TenantOnboardingData data;
  final TenantOnboardingStep step;
  final String message;

  const TenantOnboardingStepSaved({
    required this.data,
    required this.step,
    required this.message,
  });

  @override
  List<Object?> get props => [data, step, message];
}

class TenantOnboardingSubmitted extends TenantOnboardingState {
  final TenantOnboardingData data;
  final String message;

  const TenantOnboardingSubmitted({required this.data, required this.message});

  @override
  List<Object?> get props => [data, message];
}

class TenantMoveInLogisticsSubmitted extends TenantOnboardingState {
  final TenantOnboardingData data;
  final String message;

  const TenantMoveInLogisticsSubmitted({
    required this.data,
    required this.message,
  });

  @override
  List<Object?> get props => [data, message];
}

class TenantOnboardingFailed extends TenantOnboardingState {
  final String message;
  final TenantOnboardingData? data;

  const TenantOnboardingFailed({required this.message, this.data});

  @override
  List<Object?> get props => [message, data];
}
