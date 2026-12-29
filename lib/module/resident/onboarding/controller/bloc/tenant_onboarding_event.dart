part of 'tenant_onboarding_bloc.dart';

enum TenantOnboardingStep {
  personalDetails,
  identityVerification,
  coOccupants,
}

abstract class TenantOnboardingEvent extends Equatable {
  const TenantOnboardingEvent();

  @override
  List<Object?> get props => [];
}

class LoadTenantOnboarding extends TenantOnboardingEvent {
  final String leaseId;
  final String? movementId;

  const LoadTenantOnboarding({required this.leaseId, this.movementId});

  @override
  List<Object?> get props => [leaseId, movementId];
}

class SaveOnboardingPersonalDetails extends TenantOnboardingEvent {
  final String leaseId;
  final String movementId;
  final String residentId;
  final String firstName;
  final String lastName;
  final String phone;
  final String emiratesId;
  final String? nickname;

  const SaveOnboardingPersonalDetails({
    required this.leaseId,
    required this.movementId,
    required this.residentId,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.emiratesId,
    this.nickname,
  });

  @override
  List<Object?> get props => [
    leaseId,
    movementId,
    residentId,
    firstName,
    lastName,
    phone,
    emiratesId,
    nickname,
  ];
}

class SaveOnboardingIdentityDocs extends TenantOnboardingEvent {
  final String leaseId;
  final String movementId;
  final String residentId;
  final String emiratesIdDocPath;
  final String passportDocPath;
  final String visaDocPath;

  const SaveOnboardingIdentityDocs({
    required this.leaseId,
    required this.movementId,
    required this.residentId,
    required this.emiratesIdDocPath,
    required this.passportDocPath,
    required this.visaDocPath,
  });

  @override
  List<Object?> get props => [
    leaseId,
    movementId,
    residentId,
    emiratesIdDocPath,
    passportDocPath,
    visaDocPath,
  ];
}

class SaveOnboardingCoOccupants extends TenantOnboardingEvent {
  final String leaseId;
  final String movementId;
  final List<LeaseCoOccupant> coOccupants;

  const SaveOnboardingCoOccupants({
    required this.leaseId,
    required this.movementId,
    required this.coOccupants,
  });

  @override
  List<Object?> get props => [leaseId, movementId, coOccupants];
}

class SubmitTenantOnboarding extends TenantOnboardingEvent {
  final String leaseId;
  final String movementId;
  final bool rulesAccepted;

  const SubmitTenantOnboarding({
    required this.leaseId,
    required this.movementId,
    this.rulesAccepted = true,
  });

  @override
  List<Object?> get props => [leaseId, movementId, rulesAccepted];
}

class SubmitMoveInLogistics extends TenantOnboardingEvent {
  final String leaseId;
  final String movementId;
  final bool hasVehicle;
  final List<LeaseVehicle> vehicles;
  final int? accessCardsCount;
  final DateTime preferredMoveInAt;

  const SubmitMoveInLogistics({
    required this.leaseId,
    required this.movementId,
    required this.hasVehicle,
    required this.vehicles,
    this.accessCardsCount,
    required this.preferredMoveInAt,
  });

  @override
  List<Object?> get props => [
    leaseId,
    movementId,
    hasVehicle,
    vehicles,
    accessCardsCount,
    preferredMoveInAt,
  ];
}
