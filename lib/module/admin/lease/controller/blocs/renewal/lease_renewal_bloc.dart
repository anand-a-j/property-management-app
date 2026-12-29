import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:naseem/module/admin/lease/controller/repo/lease_renewal_repo.dart';
import 'package:naseem/module/admin/lease/model/lease_lifecycle_log.dart';
import 'package:naseem/module/admin/lease/model/lease_renewal.dart';

part 'lease_renewal_event.dart';
part 'lease_renewal_state.dart';

class LeaseRenewalBloc extends Bloc<LeaseRenewalEvent, LeaseRenewalState> {
  final LeaseRenewalRepo _repo;

  LeaseRenewal? _currentRenewal;
  List<LeaseLifecycleLog> _logs = const [];

  LeaseRenewalBloc({required LeaseRenewalRepo repo})
    : _repo = repo,
      super(const LeaseRenewalInitial()) {
    on<LoadLeaseRenewal>(_onLoad);
    on<InitiateRenewalProposal>(_onInitiateProposal);
    on<RecordTenantRenewalDecision>(_onRecordTenantDecision);
    on<PrepareRenewalTerms>(_onPrepareTerms);
    on<SubmitTenantRenewalAcceptance>(_onSubmitAcceptance);
    on<ActivateRenewalLease>(_onActivateRenewal);
    on<CancelLeaseRenewal>(_onCancelRenewal);
  }

  Future<void> _onLoad(
    LoadLeaseRenewal event,
    Emitter<LeaseRenewalState> emit,
  ) async {
    emit(const LeaseRenewalLoading());

    final renewalRes = await _repo.getRenewalForLease(
      leaseId: event.leaseId.trim(),
    );
    if (renewalRes.hasError) {
      emit(
        LeaseRenewalFailed(
          message: renewalRes.error ?? 'Failed to load renewal details',
        ),
      );
      return;
    }

    final logsRes = await _repo.getLifecycleLogs(leaseId: event.leaseId.trim());

    _currentRenewal = renewalRes.data;
    _logs = logsRes.data ?? const [];

    emit(LeaseRenewalLoaded(renewal: _currentRenewal, logs: _logs));
  }

  Future<void> _refreshAfterAction(
    String leaseId,
    String successMessage,
    Emitter<LeaseRenewalState> emit,
  ) async {
    final renewalRes = await _repo.getRenewalForLease(leaseId: leaseId.trim());
    final logsRes = await _repo.getLifecycleLogs(leaseId: leaseId.trim());

    if (!renewalRes.hasError) {
      _currentRenewal = renewalRes.data;
    }
    if (logsRes.hasData) {
      _logs = logsRes.data!;
    }

    emit(
      LeaseRenewalActionSuccess(
        message: successMessage,
        renewal: _currentRenewal,
        logs: _logs,
      ),
    );
  }

  Future<void> _onInitiateProposal(
    InitiateRenewalProposal event,
    Emitter<LeaseRenewalState> emit,
  ) async {
    emit(LeaseRenewalActionLoading(renewal: _currentRenewal, logs: _logs));

    final res = await _repo.initiateRenewalProposal(
      leaseId: event.leaseId.trim(),
      managerId: event.managerId.trim(),
      proposedRent: event.proposedRent,
      proposalNotes: event.proposalNotes?.trim(),
    );

    if (res.hasError) {
      emit(
        LeaseRenewalFailed(
          message: res.error ?? 'Failed to send renewal proposal',
          renewal: _currentRenewal,
          logs: _logs,
        ),
      );
      return;
    }

    await _refreshAfterAction(
      event.leaseId,
      'Renewal proposal sent to resident',
      emit,
    );
  }

  Future<void> _onRecordTenantDecision(
    RecordTenantRenewalDecision event,
    Emitter<LeaseRenewalState> emit,
  ) async {
    emit(LeaseRenewalActionLoading(renewal: _currentRenewal, logs: _logs));

    final res = await _repo.recordTenantDecision(
      renewalId: event.renewalId.trim(),
      leaseId: event.leaseId.trim(),
      residentId: event.residentId.trim(),
      decision: event.decision.trim(),
      reason: event.reason?.trim(),
    );

    if (res.hasError) {
      emit(
        LeaseRenewalFailed(
          message: res.error ?? 'Failed to record decision',
          renewal: _currentRenewal,
          logs: _logs,
        ),
      );
      return;
    }

    final message = event.decision == 'renew'
        ? 'Renewal confirmed! Your manager will prepare the new lease terms.'
        : 'Move-out decision recorded. Your property manager has been notified.';

    await _refreshAfterAction(event.leaseId, message, emit);
  }

  Future<void> _onPrepareTerms(
    PrepareRenewalTerms event,
    Emitter<LeaseRenewalState> emit,
  ) async {
    emit(LeaseRenewalActionLoading(renewal: _currentRenewal, logs: _logs));

    final res = await _repo.prepareRenewalLeaseTerms(
      renewalId: event.renewalId.trim(),
      currentLeaseId: event.currentLeaseId.trim(),
      managerId: event.managerId.trim(),
      leaseNumber: event.leaseNumber.trim(),
      startDate: event.startDate,
      endDate: event.endDate,
      annualRent: event.annualRent,
      securityDeposit: event.securityDeposit,
      paymentFrequency: event.paymentFrequency.trim(),
      numberOfCheques: event.numberOfCheques,
      description: event.description?.trim(),
      leaseUrl: event.leaseUrl?.trim(),
    );

    if (res.hasError) {
      emit(
        LeaseRenewalFailed(
          message: res.error ?? 'Failed to prepare new lease terms',
          renewal: _currentRenewal,
          logs: _logs,
        ),
      );
      return;
    }

    await _refreshAfterAction(
      event.currentLeaseId,
      'New renewal lease terms shared with tenant for acceptance',
      emit,
    );
  }

  Future<void> _onSubmitAcceptance(
    SubmitTenantRenewalAcceptance event,
    Emitter<LeaseRenewalState> emit,
  ) async {
    emit(LeaseRenewalActionLoading(renewal: _currentRenewal, logs: _logs));

    final res = await _repo.submitTenantRenewalAcceptance(
      renewalId: event.renewalId.trim(),
      residentId: event.residentId.trim(),
      chequeNumber: event.chequeNumber.trim(),
      chequeBankName: event.chequeBankName.trim(),
      chequeDate: event.chequeDate,
      chequeAmount: event.chequeAmount,
      chequeCopyPath: event.chequeCopyPath?.trim(),
    );

    if (res.hasError) {
      emit(
        LeaseRenewalFailed(
          message: res.error ?? 'Failed to submit renewal acceptance',
          renewal: _currentRenewal,
          logs: _logs,
        ),
      );
      return;
    }

    await _refreshAfterAction(
      event.currentLeaseId,
      'Renewal terms accepted and cheque submitted!',
      emit,
    );
  }

  Future<void> _onActivateRenewal(
    ActivateRenewalLease event,
    Emitter<LeaseRenewalState> emit,
  ) async {
    emit(LeaseRenewalActionLoading(renewal: _currentRenewal, logs: _logs));

    final res = await _repo.activateRenewalLease(
      renewalId: event.renewalId.trim(),
      managerId: event.managerId.trim(),
      activateImmediately: event.activateImmediately,
    );

    if (res.hasError) {
      emit(
        LeaseRenewalFailed(
          message: res.error ?? 'Failed to activate renewal lease',
          renewal: _currentRenewal,
          logs: _logs,
        ),
      );
      return;
    }

    final resultingStatus = res.data;
    final msg = resultingStatus == 'active'
        ? 'Renewal lease activated! Payment schedule generated and previous lease archived.'
        : 'Renewal lease scheduled! Payment schedule generated; it will activate automatically on start date.';

    await _refreshAfterAction(event.currentLeaseId, msg, emit);
  }

  Future<void> _onCancelRenewal(
    CancelLeaseRenewal event,
    Emitter<LeaseRenewalState> emit,
  ) async {
    emit(LeaseRenewalActionLoading(renewal: _currentRenewal, logs: _logs));

    final res = await _repo.cancelRenewal(
      renewalId: event.renewalId.trim(),
      leaseId: event.leaseId.trim(),
      orgId: event.orgId.trim(),
      managerId: event.managerId.trim(),
      reason: event.reason?.trim(),
    );

    if (res.hasError) {
      emit(
        LeaseRenewalFailed(
          message: res.error ?? 'Failed to cancel renewal',
          renewal: _currentRenewal,
          logs: _logs,
        ),
      );
      return;
    }

    await _refreshAfterAction(event.leaseId, 'Renewal process cancelled', emit);
  }
}
