import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:naseem/core/enum/lease_move_out_status.dart';
import 'package:naseem/module/admin/lease/controller/repo/lease_move_out_repo.dart';
import 'package:naseem/module/admin/lease/model/lease_lifecycle_log.dart';
import 'package:naseem/module/admin/lease/model/lease_move_out.dart';

part 'lease_move_out_event.dart';
part 'lease_move_out_state.dart';

class LeaseMoveOutBloc extends Bloc<LeaseMoveOutEvent, LeaseMoveOutState> {
  final LeaseMoveOutRepo _repo;

  LeaseMoveOut? _currentMoveOut;
  List<LeaseLifecycleLog> _logs = const [];

  LeaseMoveOutBloc({required LeaseMoveOutRepo repo})
    : _repo = repo,
      super(const LeaseMoveOutInitial()) {
    on<LoadLeaseMoveOut>(_onLoad);
    on<InitiateLeaseMoveOut>(_onInitiate);
    on<SaveMoveOutInspection>(_onSaveInspection);
    on<SaveMoveOutDepositSettlement>(_onSaveDepositSettlement);
    on<CompleteMoveOutAndClose>(_onCompleteAndClose);
  }

  Future<void> _onLoad(
    LoadLeaseMoveOut event,
    Emitter<LeaseMoveOutState> emit,
  ) async {
    emit(const LeaseMoveOutLoading());

    final res = await _repo.getMoveOutForLease(leaseId: event.leaseId.trim());
    if (res.hasError) {
      emit(
        LeaseMoveOutFailed(
          message: res.error ?? 'Failed to load move-out details',
        ),
      );
      return;
    }

    final logsRes = await _repo.getLifecycleLogs(leaseId: event.leaseId.trim());

    _currentMoveOut = res.data;
    _logs = logsRes.data ?? const [];

    emit(LeaseMoveOutLoaded(moveOut: _currentMoveOut, logs: _logs));
  }

  Future<void> _refreshAfterAction(
    String leaseId,
    String successMessage,
    Emitter<LeaseMoveOutState> emit,
  ) async {
    final res = await _repo.getMoveOutForLease(leaseId: leaseId.trim());
    final logsRes = await _repo.getLifecycleLogs(leaseId: leaseId.trim());

    if (!res.hasError) {
      _currentMoveOut = res.data;
    }
    if (logsRes.hasData) {
      _logs = logsRes.data!;
    }

    emit(
      LeaseMoveOutActionSuccess(
        message: successMessage,
        moveOut: _currentMoveOut,
        logs: _logs,
      ),
    );
  }

  Future<void> _onInitiate(
    InitiateLeaseMoveOut event,
    Emitter<LeaseMoveOutState> emit,
  ) async {
    emit(LeaseMoveOutActionLoading(moveOut: _currentMoveOut, logs: _logs));

    final res = await _repo.initiateMoveOut(
      leaseId: event.leaseId.trim(),
      actorId: event.actorId.trim(),
      reason: event.reason?.trim(),
    );

    if (res.hasError) {
      emit(
        LeaseMoveOutFailed(
          message: res.error ?? 'Failed to initiate move-out',
          moveOut: _currentMoveOut,
          logs: _logs,
        ),
      );
      return;
    }

    await _refreshAfterAction(
      event.leaseId,
      'Move-out workflow initiated. Please schedule property inspection.',
      emit,
    );
  }

  Future<void> _onSaveInspection(
    SaveMoveOutInspection event,
    Emitter<LeaseMoveOutState> emit,
  ) async {
    emit(LeaseMoveOutActionLoading(moveOut: _currentMoveOut, logs: _logs));

    final res = await _repo.saveInspection(
      moveOutId: event.moveOutId.trim(),
      leaseId: event.leaseId.trim(),
      orgId: event.orgId.trim(),
      managerId: event.managerId.trim(),
      inspectionDate: event.inspectionDate,
      inspectorName: event.inspectorName.trim(),
      damageFound: event.damageFound,
      damageDescription: event.damageDescription?.trim(),
      allKeysAndAccessItemsReturned: event.allKeysAndAccessItemsReturned,
      inspectionReportPath: event.inspectionReportPath?.trim(),
      inspectionPhotoPaths: event.inspectionPhotoPaths,
      markCompleted: event.markCompleted,
    );

    if (res.hasError) {
      emit(
        LeaseMoveOutFailed(
          message: res.error ?? 'Failed to save inspection details',
          moveOut: _currentMoveOut,
          logs: _logs,
        ),
      );
      return;
    }

    await _refreshAfterAction(
      event.leaseId,
      event.markCompleted
          ? 'Property inspection completed'
          : 'Property inspection scheduled',
      emit,
    );
  }

  Future<void> _onSaveDepositSettlement(
    SaveMoveOutDepositSettlement event,
    Emitter<LeaseMoveOutState> emit,
  ) async {
    emit(LeaseMoveOutActionLoading(moveOut: _currentMoveOut, logs: _logs));

    final res = await _repo.saveDepositSettlement(
      moveOutId: event.moveOutId.trim(),
      leaseId: event.leaseId.trim(),
      orgId: event.orgId.trim(),
      managerId: event.managerId.trim(),
      securityDepositAmount: event.securityDepositAmount,
      deductionsAmount: event.deductionsAmount,
      deductionsNotes: event.deductionsNotes?.trim(),
      outstandingDuesAmount: event.outstandingDuesAmount,
      refundStatus: event.refundStatus,
      refundReference: event.refundReference?.trim(),
      currentStatus: event.currentStatus ?? _currentMoveOut?.status,
    );

    if (res.hasError) {
      emit(
        LeaseMoveOutFailed(
          message: res.error ?? 'Failed to save deposit settlement',
          moveOut: _currentMoveOut,
          logs: _logs,
        ),
      );
      return;
    }

    await _refreshAfterAction(
      event.leaseId,
      'Security deposit settlement updated (${event.refundStatus.label})',
      emit,
    );
  }

  Future<void> _onCompleteAndClose(
    CompleteMoveOutAndClose event,
    Emitter<LeaseMoveOutState> emit,
  ) async {
    emit(LeaseMoveOutActionLoading(moveOut: _currentMoveOut, logs: _logs));

    final res = await _repo.completeMoveOutAndCloseLease(
      moveOutId: event.moveOutId.trim(),
      managerId: event.managerId.trim(),
    );

    if (res.hasError) {
      emit(
        LeaseMoveOutFailed(
          message: res.error ?? 'Failed to close lease',
          moveOut: _currentMoveOut,
          logs: _logs,
        ),
      );
      return;
    }

    await _refreshAfterAction(
      event.leaseId,
      'Move-out completed, lease closed, and unit released!',
      emit,
    );
  }
}
