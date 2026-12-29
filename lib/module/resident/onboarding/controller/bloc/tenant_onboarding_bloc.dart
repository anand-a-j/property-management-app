import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../admin/lease/controller/repo/lease_movement_repo.dart';
import '../../../../admin/lease/model/lease_co_occupant.dart';
import '../../../../admin/lease/model/lease_vehicle.dart';
import '../../../../admin/lease/model/tenant_onboarding_data.dart';

part 'tenant_onboarding_event.dart';
part 'tenant_onboarding_state.dart';

class TenantOnboardingBloc
    extends Bloc<TenantOnboardingEvent, TenantOnboardingState> {
  final LeaseMovementRepo _repository;

  TenantOnboardingData? _currentData;

  TenantOnboardingBloc({required LeaseMovementRepo repository})
    : _repository = repository,
      super(const TenantOnboardingInitial()) {
    on<LoadTenantOnboarding>(_onLoad);
    on<SaveOnboardingPersonalDetails>(_onSavePersonalDetails);
    on<SaveOnboardingIdentityDocs>(_onSaveIdentityDocs);
    on<SaveOnboardingCoOccupants>(_onSaveCoOccupants);
    on<SubmitTenantOnboarding>(_onSubmitOnboarding);
    on<SubmitMoveInLogistics>(_onSubmitMoveInLogistics);
  }

  Future<void> _onLoad(
    LoadTenantOnboarding event,
    Emitter<TenantOnboardingState> emit,
  ) async {
    emit(const TenantOnboardingLoading());

    final response = await _repository.getTenantOnboardingData(
      leaseId: event.leaseId.trim(),
      movementId: event.movementId?.trim(),
    );

    if (response.hasData) {
      _currentData = response.data!;
      emit(TenantOnboardingLoaded(data: response.data!));
    } else {
      emit(
        TenantOnboardingFailed(
          message: response.error ?? 'Failed to load onboarding data',
        ),
      );
    }
  }

  Future<void> _onSavePersonalDetails(
    SaveOnboardingPersonalDetails event,
    Emitter<TenantOnboardingState> emit,
  ) async {
    emit(TenantOnboardingSaving(data: _currentData));

    final response = await _repository.savePersonalDetails(
      movementId: event.movementId.trim(),
      residentId: event.residentId.trim(),
      firstName: event.firstName.trim(),
      lastName: event.lastName.trim(),
      phone: event.phone.trim(),
      emiratesId: event.emiratesId.trim(),
      nickname: event.nickname?.trim(),
    );

    if (response.hasError) {
      emit(
        TenantOnboardingFailed(
          message: response.error ?? 'Failed to save personal details',
          data: _currentData,
        ),
      );
      return;
    }

    final refreshed = await _repository.getTenantOnboardingData(
      leaseId: event.leaseId.trim(),
      movementId: event.movementId.trim(),
    );

    if (refreshed.hasData) {
      _currentData = refreshed.data!;
      emit(
        TenantOnboardingStepSaved(
          data: refreshed.data!,
          step: TenantOnboardingStep.personalDetails,
          message: 'Personal details saved',
        ),
      );
    } else {
      emit(
        TenantOnboardingFailed(
          message: refreshed.error ?? 'Saved, but failed to refresh data',
          data: _currentData,
        ),
      );
    }
  }

  Future<void> _onSaveIdentityDocs(
    SaveOnboardingIdentityDocs event,
    Emitter<TenantOnboardingState> emit,
  ) async {
    emit(TenantOnboardingSaving(data: _currentData));

    final response = await _repository.saveIdentityDocuments(
      movementId: event.movementId.trim(),
      residentId: event.residentId.trim(),
      emiratesIdDocPath: event.emiratesIdDocPath.trim(),
      passportDocPath: event.passportDocPath.trim(),
      visaDocPath: event.visaDocPath.trim(),
    );

    if (response.hasError) {
      emit(
        TenantOnboardingFailed(
          message: response.error ?? 'Failed to save identity documents',
          data: _currentData,
        ),
      );
      return;
    }

    final refreshed = await _repository.getTenantOnboardingData(
      leaseId: event.leaseId.trim(),
      movementId: event.movementId.trim(),
    );

    if (refreshed.hasData) {
      _currentData = refreshed.data!;
      emit(
        TenantOnboardingStepSaved(
          data: refreshed.data!,
          step: TenantOnboardingStep.identityVerification,
          message: 'Identity documents saved',
        ),
      );
    } else {
      emit(
        TenantOnboardingFailed(
          message: refreshed.error ?? 'Saved, but failed to refresh data',
          data: _currentData,
        ),
      );
    }
  }

  Future<void> _onSaveCoOccupants(
    SaveOnboardingCoOccupants event,
    Emitter<TenantOnboardingState> emit,
  ) async {
    emit(TenantOnboardingSaving(data: _currentData));

    final response = await _repository.saveCoOccupants(
      leaseId: event.leaseId.trim(),
      movementId: event.movementId.trim(),
      coOccupants: event.coOccupants,
    );

    if (response.hasError) {
      emit(
        TenantOnboardingFailed(
          message: response.error ?? 'Failed to save co-occupants',
          data: _currentData,
        ),
      );
      return;
    }

    final refreshed = await _repository.getTenantOnboardingData(
      leaseId: event.leaseId.trim(),
      movementId: event.movementId.trim(),
    );

    if (refreshed.hasData) {
      _currentData = refreshed.data!;
      emit(
        TenantOnboardingStepSaved(
          data: refreshed.data!,
          step: TenantOnboardingStep.coOccupants,
          message: 'Co-occupants saved',
        ),
      );
    } else {
      emit(
        TenantOnboardingFailed(
          message: refreshed.error ?? 'Saved, but failed to refresh data',
          data: _currentData,
        ),
      );
    }
  }

  Future<void> _onSubmitOnboarding(
    SubmitTenantOnboarding event,
    Emitter<TenantOnboardingState> emit,
  ) async {
    emit(TenantOnboardingSaving(data: _currentData));

    final response = await _repository.submitOnboarding(
      movementId: event.movementId.trim(),
      rulesAccepted: event.rulesAccepted,
    );

    if (response.hasError) {
      emit(
        TenantOnboardingFailed(
          message: response.error ?? 'Failed to submit onboarding',
          data: _currentData,
        ),
      );
      return;
    }

    final refreshed = await _repository.getTenantOnboardingData(
      leaseId: event.leaseId.trim(),
      movementId: event.movementId.trim(),
    );

    if (refreshed.hasData) {
      _currentData = refreshed.data!;
      emit(
        TenantOnboardingSubmitted(
          data: refreshed.data!,
          message: 'Onboarding submitted. Waiting for manager approval.',
        ),
      );
    } else {
      emit(
        TenantOnboardingFailed(
          message: refreshed.error ?? 'Submitted, but failed to refresh data',
          data: _currentData,
        ),
      );
    }
  }

  Future<void> _onSubmitMoveInLogistics(
    SubmitMoveInLogistics event,
    Emitter<TenantOnboardingState> emit,
  ) async {
    emit(TenantOnboardingSaving(data: _currentData));

    final response = await _repository.submitMoveInDetails(
      leaseId: event.leaseId.trim(),
      movementId: event.movementId.trim(),
      hasVehicle: event.hasVehicle,
      vehicles: event.vehicles,
      accessCardsCount: event.accessCardsCount,
      preferredMoveInAt: event.preferredMoveInAt,
    );

    if (response.hasError) {
      emit(
        TenantOnboardingFailed(
          message: response.error ?? 'Failed to submit move-in details',
          data: _currentData,
        ),
      );
      return;
    }

    final refreshed = await _repository.getTenantOnboardingData(
      leaseId: event.leaseId.trim(),
      movementId: event.movementId.trim(),
    );

    if (refreshed.hasData) {
      _currentData = refreshed.data!;
      emit(
        TenantMoveInLogisticsSubmitted(
          data: refreshed.data!,
          message:
              'Move-in details submitted. Security has been notified of your schedule.',
        ),
      );
    } else {
      emit(
        TenantOnboardingFailed(
          message: refreshed.error ?? 'Submitted, but failed to refresh data',
          data: _currentData,
        ),
      );
    }
  }
}
