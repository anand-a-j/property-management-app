import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../model/lease_movement.dart';
import '../../repo/lease_movement_repo.dart';

part 'lease_movement_event.dart';
part 'lease_movement_state.dart';

class LeaseMovementBloc extends Bloc<LeaseMovementEvent, LeaseMovementState> {
  final LeaseMovementRepo _repository;

  LeaseMovementBloc({required LeaseMovementRepo repository})
    : _repository = repository,
      super(const LeaseMovementInitial()) {
    on<FetchMovementsEvent>(_onFetchMovements);
    on<FetchMovementByIdEvent>(_onFetchMovementById);
    on<ApproveOnboardingByManagerEvent>(_onApproveOnboardingByManager);
    on<RejectOnboardingByManagerEvent>(_onRejectOnboardingByManager);
    on<CreateMoveOutEvent>(_onCreateMoveOut);
    on<ApproveMoveOutByManagerEvent>(_onApproveMoveOutByManager);
    on<CompleteMovementBySecurityEvent>(_onCompleteBySecurity);
    on<CompleteMoveInByManagerEvent>(_onCompleteMoveInByManager);
    on<RejectMovementBySecurityEvent>(_onRejectBySecurity);
  }

  Future<void> _onFetchMovements(
    FetchMovementsEvent event,
    Emitter<LeaseMovementState> emit,
  ) async {
    emit(const LeaseMovementLoading());

    final response = await _repository.getMovements(
      leaseId: event.leaseId.trim(),
    );

    if (response.hasData) {
      emit(LeaseMovementsLoaded(movements: response.data!));
    } else {
      emit(
        LeaseMovementFailed(
          message: response.error ?? 'Failed to load lease movements',
        ),
      );
    }
  }

  Future<void> _onFetchMovementById(
    FetchMovementByIdEvent event,
    Emitter<LeaseMovementState> emit,
  ) async {
    emit(const LeaseMovementLoading());

    final response = await _repository.getMovementById(
      movementId: event.movementId.trim(),
    );

    if (response.hasData) {
      emit(LeaseMovementDetailLoaded(movement: response.data!));
    } else {
      emit(
        LeaseMovementFailed(
          message: response.error ?? 'Failed to load movement details',
        ),
      );
    }
  }

  Future<void> _onApproveOnboardingByManager(
    ApproveOnboardingByManagerEvent event,
    Emitter<LeaseMovementState> emit,
  ) async {
    emit(const LeaseMovementActionLoading());

    final response = await _repository.approveOnboardingByManager(
      movementId: event.movementId.trim(),
      managerId: event.managerId.trim(),
    );

    if (response.hasError) {
      emit(
        LeaseMovementFailed(
          message: response.error ?? 'Failed to approve onboarding',
        ),
      );
    } else {
      emit(
        const LeaseMovementActionSuccess(
          message:
              'Onboarding approved. Lease is now active and payment schedule has been generated.',
        ),
      );
    }
  }

  Future<void> _onRejectOnboardingByManager(
    RejectOnboardingByManagerEvent event,
    Emitter<LeaseMovementState> emit,
  ) async {
    emit(const LeaseMovementActionLoading());

    final response = await _repository.rejectOnboardingByManager(
      movementId: event.movementId.trim(),
      leaseId: event.leaseId.trim(),
      managerId: event.managerId.trim(),
      reason: event.reason.trim(),
    );

    if (response.hasError) {
      emit(
        LeaseMovementFailed(
          message: response.error ?? 'Failed to reject onboarding',
        ),
      );
    } else {
      emit(
        const LeaseMovementActionSuccess(
          message: 'Changes requested. Tenant has been notified.',
        ),
      );
    }
  }

  Future<void> _onCreateMoveOut(
    CreateMoveOutEvent event,
    Emitter<LeaseMovementState> emit,
  ) async {
    emit(const LeaseMovementActionLoading());

    final response = await _repository.createMoveOutRequest(
      leaseId: event.leaseId.trim(),
      requestedBy: event.requestedBy.trim(),
    );

    if (response.hasData) {
      emit(
        const LeaseMovementActionSuccess(
          message: 'Move-out request submitted successfully',
        ),
      );
    } else {
      emit(
        LeaseMovementFailed(
          message: response.error ?? 'Failed to create move-out request',
        ),
      );
    }
  }

  Future<void> _onApproveMoveOutByManager(
    ApproveMoveOutByManagerEvent event,
    Emitter<LeaseMovementState> emit,
  ) async {
    emit(const LeaseMovementActionLoading());

    final response = await _repository.approveMoveOutByManager(
      movementId: event.movementId.trim(),
      managerId: event.managerId.trim(),
    );

    if (response.hasError) {
      emit(
        LeaseMovementFailed(
          message: response.error ?? 'Failed to approve move-out',
        ),
      );
    } else {
      emit(
        const LeaseMovementActionSuccess(
          message: 'Move-out approved by manager',
        ),
      );
    }
  }

  Future<void> _onCompleteBySecurity(
    CompleteMovementBySecurityEvent event,
    Emitter<LeaseMovementState> emit,
  ) async {
    emit(const LeaseMovementActionLoading());

    final response = await _repository.completeBySecurity(
      movementId: event.movementId.trim(),
      securityId: event.securityId.trim(),
    );

    if (response.hasError) {
      emit(
        LeaseMovementFailed(
          message: response.error ?? 'Failed to approve security check-in',
        ),
      );
    } else {
      emit(
        const LeaseMovementActionSuccess(
          message:
              'Security check-in approved. Pending final manager approval to complete move-in.',
        ),
      );
    }
  }

  Future<void> _onCompleteMoveInByManager(
    CompleteMoveInByManagerEvent event,
    Emitter<LeaseMovementState> emit,
  ) async {
    emit(const LeaseMovementActionLoading());

    final response = await _repository.completeMoveInByManager(
      movementId: event.movementId.trim(),
      managerId: event.managerId.trim(),
    );

    if (response.hasError) {
      emit(
        LeaseMovementFailed(
          message: response.error ?? 'Failed to complete move-in',
        ),
      );
    } else {
      emit(
        const LeaseMovementActionSuccess(
          message: 'Move-in approved and completed by manager.',
        ),
      );
    }
  }

  Future<void> _onRejectBySecurity(
    RejectMovementBySecurityEvent event,
    Emitter<LeaseMovementState> emit,
  ) async {
    emit(const LeaseMovementActionLoading());

    final response = await _repository.rejectBySecurity(
      movementId: event.movementId.trim(),
      securityId: event.securityId.trim(),
      reason: event.reason.trim(),
    );

    if (response.hasError) {
      emit(
        LeaseMovementFailed(
          message: response.error ?? 'Failed to reject movement',
        ),
      );
    } else {
      emit(
        const LeaseMovementActionSuccess(
          message: 'Movement rejected by security',
        ),
      );
    }
  }
}
