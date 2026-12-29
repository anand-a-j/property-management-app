import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/enum/lease_move_out_status.dart';
import 'package:naseem/core/utils/snackbar_manager.dart';
import 'package:naseem/module/admin/lease/controller/repo/lease_move_out_repo.dart';
import 'package:naseem/module/admin/lease/model/lease.dart';
import 'package:naseem/module/admin/lease/model/lease_move_out.dart';
import 'package:naseem/module/admin/payment/view/dialog/security_deposit_return_sheet.dart';
import 'package:naseem/routes/args/lease_move_out_args.dart';
import 'package:naseem/routes/args/tenant_onboarding_args.dart';
import 'package:naseem/routes/router_path.dart';

import '../../../../../../core/enum/lease_movement_status.dart';
import '../../../../../../core/enum/lease_status.dart';
import '../../../../../../core/extension/lease_movement_extension.dart';
import '../../../../../../core/extension/lease_stepper_status.dart';
import '../../../../../../core/widgets/error_state_view.dart';
import '../../../../../../core/widgets/reason_dialog_body.dart';
import '../../../controller/blocs/bloc/lease_movement_bloc.dart';
import '../../../model/lease_movement.dart';
import 'lease_history_stepper_tile.dart';

class LeaseHistoryStepper extends StatefulWidget {
  const LeaseHistoryStepper({
    super.key,
    required this.lease,
    required this.currentUserId,
    required this.isFromResident,
    this.unitName = '',
    this.communityName = '',
  });

  final Lease lease;
  final String currentUserId;
  final bool isFromResident;
  final String unitName;
  final String communityName;

  @override
  State<LeaseHistoryStepper> createState() => _LeaseHistoryStepperState();
}

class _LeaseHistoryStepperState extends State<LeaseHistoryStepper> {
  final LeaseMoveOutRepo _moveOutRepo = LeaseMoveOutRepo();

  List<LeaseMovement> _movements = const [];
  LeaseMoveOut? _moveOut;
  bool _loaded = false;
  bool _isMoveOutActionBusy = false;

  LeaseMovementBloc get _bloc => context.read<LeaseMovementBloc>();

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  void _fetch() {
    _bloc.add(FetchMovementsEvent(leaseId: widget.lease.id));
    _fetchMoveOut();
  }

  Future<void> _fetchMoveOut() async {
    final res = await _moveOutRepo.getMoveOutForLease(
      leaseId: widget.lease.id,
    );
    if (!mounted) return;
    if (!res.hasError) {
      setState(() {
        _moveOut = res.data;
      });
    }
  }

  // ---------------------------------------------------------------- actions

  Future<void> _openMoveOutFlow() async {
    await context.push(
      RouterPath.leaseMoveOut,
      extra: LeaseMoveOutArgs(
        lease: widget.lease,
        unitName: widget.unitName,
        communityName: widget.communityName,
      ),
    );
    if (mounted) _fetch();
  }

  Future<void> _residentRequestMoveOut() async {
    if (_isMoveOutActionBusy) return;
    setState(() => _isMoveOutActionBusy = true);
    final res = await _moveOutRepo.initiateMoveOut(
      leaseId: widget.lease.id,
      actorId: widget.currentUserId,
    );
    if (!mounted) return;
    setState(() => _isMoveOutActionBusy = false);
    if (res.hasError) {
      Snack.error(res.error ?? 'Failed to request move-out');
      return;
    }
    Snack.success('Move-out requested. Manager will conduct inspection.');
    _fetch();
  }

  Future<void> _openDepositReturnSheet(LeaseMoveOut moveOut) async {
    final updated = await showSecurityDepositReturnSheet(
      context,
      moveOut: moveOut,
      titleSubtitle:
          '${widget.lease.leaseNumber}${widget.unitName.isNotEmpty ? ' · ${widget.unitName}' : ''}',
      isReadOnly: widget.isFromResident,
    );
    if (updated && mounted) {
      _fetchMoveOut();
    }
  }

  void _managerApproveOnboarding(LeaseMovement m) {
    if (widget.isFromResident) return;

    _bloc.add(
      ApproveOnboardingByManagerEvent(
        movementId: m.id,
        managerId: widget.currentUserId,
      ),
    );
  }

  Future<void> _managerRejectOnboarding(LeaseMovement m) async {
    if (widget.isFromResident) return;

    final reason = await _askReason('Request Changes / Reject');
    if (reason == null || !mounted) return;

    _bloc.add(
      RejectOnboardingByManagerEvent(
        movementId: m.id,
        leaseId: widget.lease.id,
        managerId: widget.currentUserId,
        reason: reason,
      ),
    );
  }

  void _securityAccept(LeaseMovement m) {
    if (widget.isFromResident) return;

    _bloc.add(
      CompleteMovementBySecurityEvent(
        movementId: m.id,
        securityId: widget.currentUserId,
      ),
    );
  }

  Future<void> _securityReject(LeaseMovement m) async {
    if (widget.isFromResident) return;

    final reason = await _askReason('Reject check-in');
    if (reason == null || !mounted) return;

    _bloc.add(
      RejectMovementBySecurityEvent(
        movementId: m.id,
        securityId: widget.currentUserId,
        reason: reason,
      ),
    );
  }

  void _managerFinalApproveMoveIn(LeaseMovement m) {
    if (widget.isFromResident) return;

    _bloc.add(
      CompleteMoveInByManagerEvent(
        movementId: m.id,
        managerId: widget.currentUserId,
      ),
    );
  }

  Future<void> _openOnboardingReview(LeaseMovement m) async {
    await context.push(
      RouterPath.tenantOnboarding,
      extra: TenantOnboardingArgs(
        leaseId: widget.lease.id,
        movementId: m.id,
        isReadOnly: !widget.isFromResident,
      ),
    );
    if (mounted) _fetch();
  }

  Future<String?> _askReason(String title) {
    return showDialog<String>(
      context: context,
      builder: (_) => ReasonDialogBody(
        title: title,
        cancelTitle: 'Cancel',
        submitTitle: 'Reject',
        isWarning: true,
      ),
    );
  }

  // ------------------------------------------------------------------ build

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LeaseMovementBloc, LeaseMovementState>(
      listener: (context, state) {
        if (state is LeaseMovementsLoaded) {
          setState(() {
            _movements = state.movements;
            _loaded = true;
          });
        } else if (state is LeaseMovementActionSuccess) {
          Snack.success(state.message);
          _fetch();
        } else if (state is LeaseMovementFailed && _loaded) {
          Snack.error(state.message);
        }
      },
      builder: (context, state) {
        final busy =
            state is LeaseMovementLoading ||
            state is LeaseMovementActionLoading ||
            _isMoveOutActionBusy;

        if (!_loaded) {
          if (state is LeaseMovementFailed) {
            return ErrorStateView(
              retryOnTap: _fetch,
              isHalf: true,
              message: state.message,
            );
          }

          return const Center(child: CircularProgressIndicator());
        }

        final moveIn = _latest(true);
        final canStartMoveOut = _canStartMoveOut();

        return Padding(
          padding: const EdgeInsets.all(AppConsts.pSide),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 4,
                  child: busy ? const LinearProgressIndicator() : null,
                ),

                AbsorbPointer(
                  absorbing: busy,
                  child: Column(children: _buildTiles()),
                ),

                // Manager quick button to inspect full read-only onboarding submission
                if (!widget.isFromResident &&
                    moveIn != null &&
                    moveIn.status != LeaseMovementStatus.notStarted)
                  Padding(
                    padding: const EdgeInsets.only(top: AppConsts.pMedium),
                    child: OutlinedButton.icon(
                      onPressed: busy
                          ? null
                          : () => _openOnboardingReview(moveIn),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: context.primary,
                        side: BorderSide(color: context.primary),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppConsts.rSmall),
                        ),
                      ),
                      icon: const Icon(Icons.fact_check_outlined),
                      label: Text(
                        moveIn.isAwaitingManagerApproval
                            ? 'Review Onboarding & Documents'
                            : 'View Onboarding Details',
                      ),
                    ),
                  ),

                // Unified Move-Out entry button once move-in is completed
                if (canStartMoveOut)
                  Padding(
                    padding: const EdgeInsets.only(top: AppConsts.pMedium),
                    child: CustomButton(
                      label: widget.isFromResident
                          ? 'Request Move-Out'
                          : 'Start Move-Out',
                      onPressed: busy
                          ? () {}
                          : (widget.isFromResident
                                ? _residentRequestMoveOut
                                : _openMoveOutFlow),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  bool get _leaseEnded =>
      widget.lease.endDate.isBefore(DateTime.now()) ||
      widget.lease.status == LeaseStatus.expired ||
      widget.lease.status == LeaseStatus.terminated ||
      _moveOut?.status == LeaseMoveOutStatus.completed;

  List<Widget> _buildTiles() {
    final lease = widget.lease;
    final moveIns = _movements.where((m) => m.isMoveIn).toList()
      ..sort((a, b) => a.requestedAt.compareTo(b.requestedAt));
    final ended = _leaseEnded;

    return [
      LeaseHistoryStepperTile(
        title: 'Lease Created',
        date: _fmt(lease.createdAt),
        status: LeaseStepperStatus.completed,
      ),

      for (final movement in moveIns) ..._moveInTiles(movement),

      if (_moveOut != null) ..._unifiedMoveOutTiles(_moveOut!),

      LeaseHistoryStepperTile(
        title: 'Lease Expired / Terminated',
        date: ended
            ? _fmt(_moveOut?.closedAt ?? lease.endDate)
            : '-',
        status: ended
            ? LeaseStepperStatus.completed
            : LeaseStepperStatus.pending,
        isLast: true,
      ),
    ];
  }

  String _fmt(DateTime? date) {
    return date == null
        ? '-'
        : DateFormat('d MMM yyyy, h:mm a').format(date.toLocal());
  }

  String _fmtAmount(double amount) =>
      'AED ${NumberFormat('#,##0.##').format(amount)}';

  LeaseMovement? _latest(bool moveIn) {
    final list =
        _movements.where((movement) => movement.isMoveIn == moveIn).toList()
          ..sort((a, b) => b.requestedAt.compareTo(a.requestedAt));

    return list.isEmpty ? null : list.first;
  }

  bool _canStartMoveOut() {
    if (widget.lease.status != LeaseStatus.active) return false;
    final moveIn = _latest(true);
    if (moveIn == null || !moveIn.isCompleted) return false;
    return _moveOut == null || _moveOut!.status == LeaseMoveOutStatus.cancelled;
  }

  List<Widget> _moveInTiles(LeaseMovement m) {
    final s = m.status;
    final isManagerRejected =
        s == LeaseMovementStatus.rejected &&
        (m.managerRejectionReason?.trim().isNotEmpty ?? false);
    final isSecurityRejected =
        s == LeaseMovementStatus.rejected &&
        (m.securityRejectionReason?.trim().isNotEmpty ?? false);
    final isCancelled = s == LeaseMovementStatus.cancelled;

    final isSubmitted = s == LeaseMovementStatus.submitted;
    final isApproved = s == LeaseMovementStatus.approved;
    final isSecurityApproved = s == LeaseMovementStatus.securityApproved;
    final isCompleted = s == LeaseMovementStatus.completed;

    final isOnboardingApprovedOrBeyond =
        isApproved || isSecurityApproved || isCompleted;
    final isSecurityDone = isSecurityApproved || isCompleted;

    final canReviewAsManager = !widget.isFromResident && isSubmitted;
    final canReviewAsSecurity = !widget.isFromResident && m.isReadyForSecurity;
    final canFinalApproveAsManager =
        !widget.isFromResident && m.isAwaitingFinalManagerApproval;

    final tiles = <Widget>[
      // 1. Tenant Invited (Awaiting Move-in)
      LeaseHistoryStepperTile(
        title: 'Tenant Invited (Awaiting Move-in)',
        date: _fmt(m.invitedAt ?? m.requestedAt),
        status: LeaseStepperStatus.completed,
      ),
    ];

    if (isCancelled) {
      tiles.add(
        LeaseHistoryStepperTile(
          title: 'Move-in Cancelled',
          date: _fmt(m.updatedAt),
          status: LeaseStepperStatus.rejected,
        ),
      );
      return tiles;
    }

    // 2. Tenant Onboarding Submission
    final onboardingDone = isSubmitted || isOnboardingApprovedOrBeyond;
    tiles.add(
      LeaseHistoryStepperTile(
        title: onboardingDone
            ? 'Tenant Onboarding Submitted'
            : isManagerRejected
            ? 'Onboarding Changes Requested'
            : s == LeaseMovementStatus.inProgress
            ? 'Tenant Onboarding In Progress'
            : 'Tenant Onboarding Not Started',
        subtitle: isManagerRejected ? m.managerRejectionReason : null,
        date: _fmt(m.onboardingSubmittedAt),
        badgeText: 'Tenant',
        status: onboardingDone
            ? LeaseStepperStatus.completed
            : isManagerRejected
            ? LeaseStepperStatus.rejected
            : s == LeaseMovementStatus.inProgress
            ? LeaseStepperStatus.active
            : LeaseStepperStatus.pending,
      ),
    );

    // 3. Manager Onboarding Verification & Approval (activates lease + generates payments)
    tiles.add(
      LeaseHistoryStepperTile(
        title: isManagerRejected
            ? 'Onboarding Rejected'
            : isSubmitted
            ? 'Pending Manager Approval'
            : isOnboardingApprovedOrBeyond
            ? 'Approved · Lease Active'
            : 'Manager Approval',
        subtitle: isManagerRejected ? m.managerRejectionReason : null,
        date: _fmt(m.managerReviewedAt),
        badgeText: 'Manager',
        status: isManagerRejected
            ? LeaseStepperStatus.rejected
            : isSubmitted
            ? LeaseStepperStatus.active
            : isOnboardingApprovedOrBeyond
            ? LeaseStepperStatus.completed
            : LeaseStepperStatus.pending,
        showActions: canReviewAsManager,
        onAccept: canReviewAsManager ? () => _managerApproveOnboarding(m) : null,
        onReject: canReviewAsManager ? () => _managerRejectOnboarding(m) : null,
      ),
    );

    // 4. Tenant Move-In Logistics (Vehicles, Access Cards, Preferred Date/Time)
    final logisticsSubmitted = m.moveInDetailsSubmittedAt != null;
    final logisticsSubtitle = logisticsSubmitted && m.preferredMoveInAt != null
        ? 'Scheduled: ${_fmt(m.preferredMoveInAt)}'
              '${m.hasVehicle ? ' · ${m.vehicles.length} vehicle(s)' : ''}'
              '${m.accessCardsCount != null ? ' · ${m.accessCardsCount} card(s)' : ''}'
        : null;

    tiles.add(
      LeaseHistoryStepperTile(
        title: logisticsSubmitted
            ? 'Move-in Schedule Submitted'
            : isApproved
            ? 'Awaiting Move-in Details'
            : 'Move-in Details & Schedule',
        subtitle: logisticsSubtitle,
        date: _fmt(m.moveInDetailsSubmittedAt),
        badgeText: 'Tenant',
        status: logisticsSubmitted || isSecurityDone
            ? LeaseStepperStatus.completed
            : isApproved
            ? LeaseStepperStatus.active
            : LeaseStepperStatus.pending,
      ),
    );

    // 5. Security Check-in (Security or Manager can approve check-in)
    tiles.add(
      LeaseHistoryStepperTile(
        title: isSecurityRejected
            ? 'Security Check-in Rejected'
            : isSecurityDone
            ? 'Security Check-in Approved'
            : 'Security Check-in',
        subtitle: isSecurityRejected ? m.securityRejectionReason : null,
        date: _fmt(m.securityReviewedAt),
        badgeText: 'Security',
        status: isSecurityRejected
            ? LeaseStepperStatus.rejected
            : isSecurityDone
            ? LeaseStepperStatus.completed
            : m.isReadyForSecurity
            ? LeaseStepperStatus.active
            : LeaseStepperStatus.pending,
        showActions: canReviewAsSecurity,
        onAccept: canReviewAsSecurity ? () => _securityAccept(m) : null,
        onReject: canReviewAsSecurity ? () => _securityReject(m) : null,
      ),
    );

    if (isSecurityRejected) return tiles;

    // 6. Final Manager Move-in Approval (required to complete entire move-in)
    tiles.add(
      LeaseHistoryStepperTile(
        title: isCompleted
            ? 'Move-in Approved by Manager'
            : isSecurityApproved
            ? 'Pending Final Manager Approval'
            : 'Final Manager Move-in Approval',
        subtitle: isSecurityApproved
            ? 'Security check-in done. Manager approval is required to complete move-in.'
            : null,
        date: _fmt(m.moveInFinalApprovedAt ?? m.completedAt),
        badgeText: 'Manager',
        status: isCompleted
            ? LeaseStepperStatus.completed
            : isSecurityApproved
            ? LeaseStepperStatus.active
            : LeaseStepperStatus.pending,
        showActions: canFinalApproveAsManager,
        acceptLabel: 'Approve & Complete Move-in',
        showReject: false,
        onAccept: canFinalApproveAsManager
            ? () => _managerFinalApproveMoveIn(m)
            : null,
      ),
    );

    // 7. Move-in Completed
    tiles.add(
      LeaseHistoryStepperTile(
        title: 'Move-in Completed',
        date: _fmt(m.completedAt),
        status: isCompleted
            ? LeaseStepperStatus.completed
            : LeaseStepperStatus.pending,
      ),
    );

    return tiles;
  }

  List<Widget> _unifiedMoveOutTiles(LeaseMoveOut mo) {
    final isInspected = mo.isInspectionCompleted;
    final isClosed = mo.status == LeaseMoveOutStatus.completed;
    final isDepositProcessed =
        mo.refundStatus == DepositRefundStatus.processed;

    final inspectionSubtitle = isInspected
        ? 'Damage Found: ${mo.damageFound ? 'Yes' : 'No'}'
              ' · All Keys Returned: ${mo.allKeysAndAccessItemsReturned ? 'Yes' : 'No'}'
              '${(mo.damageFound && (mo.damageDescription?.trim().isNotEmpty ?? false)) ? '\n${mo.damageDescription!.trim()}' : ''}'
        : 'Move-out inspection is required before manager approval and lease termination.';

    final tiles = <Widget>[
      // 1. Move-Out Initiated
      LeaseHistoryStepperTile(
        title: 'Move-Out Initiated',
        subtitle: mo.reason?.trim().isNotEmpty == true ? mo.reason : null,
        date: _fmt(mo.decisionRecordedAt),
        status: LeaseStepperStatus.completed,
      ),

      // 2. Move-Out Inspection (must happen before lease termination)
      LeaseHistoryStepperTile(
        title: isInspected
            ? 'Move-Out Inspection Completed'
            : 'Move-Out Inspection Pending',
        subtitle: inspectionSubtitle,
        date: _fmt(mo.inspectionCompletedAt ?? mo.inspectionDate),
        badgeText: 'Manager',
        status: isInspected
            ? LeaseStepperStatus.completed
            : LeaseStepperStatus.active,
        showActions: !widget.isFromResident && !isInspected,
        acceptLabel: 'Complete Inspection',
        showReject: false,
        onAccept: _openMoveOutFlow,
      ),

      // 3. Manager Move-Out Approval & Lease Termination
      LeaseHistoryStepperTile(
        title: isClosed
            ? 'Move-Out Approved & Lease Terminated'
            : isInspected
            ? 'Ready for Move-Out Approval'
            : 'Manager Move-Out Approval',
        subtitle: isClosed
            ? 'Unit released as vacant.'
            : isInspected
            ? 'Inspection complete. Approve move-out to terminate lease.'
            : 'Complete move-out inspection first.',
        date: _fmt(mo.closedAt),
        badgeText: 'Manager',
        status: isClosed
            ? LeaseStepperStatus.completed
            : isInspected
            ? LeaseStepperStatus.active
            : LeaseStepperStatus.pending,
        showActions: !widget.isFromResident && isInspected && !isClosed,
        acceptLabel: 'Review & Terminate Lease',
        showReject: false,
        onAccept: _openMoveOutFlow,
      ),
    ];

    // 4. Security Deposit Return (Payments side)
    if (mo.securityDepositAmount > 0) {
      final refundable = mo.computedRefundable;
      final depositSubtitle =
          'Status: ${mo.refundStatus.label}'
          ' · Deposit: ${_fmtAmount(mo.securityDepositAmount)}'
          '${mo.deductionsAmount > 0 ? ' · Deductions: ${_fmtAmount(mo.deductionsAmount)}' : ''}'
          ' · Refundable: ${_fmtAmount(refundable < 0 ? 0 : refundable)}';

      tiles.add(
        LeaseHistoryStepperTile(
          title: isDepositProcessed
              ? 'Security Deposit Returned'
              : 'Security Deposit Return',
          subtitle: depositSubtitle,
          date: _fmt(mo.refundProcessedAt ?? mo.refundApprovedAt),
          badgeText: 'Payments',
          status: isDepositProcessed
              ? LeaseStepperStatus.completed
              : isInspected
              ? LeaseStepperStatus.active
              : LeaseStepperStatus.pending,
          showActions:
              !widget.isFromResident && isInspected && !isDepositProcessed,
          acceptLabel: 'Process Deposit Return',
          showReject: false,
          onAccept: () => _openDepositReturnSheet(mo),
        ),
      );
    }

    return tiles;
  }
}
