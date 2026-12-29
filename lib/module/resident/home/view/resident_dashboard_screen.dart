import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/enum/lease_move_out_status.dart';
import 'package:naseem/core/enum/lease_movement_status.dart';
import 'package:naseem/core/enum/lease_renewal_status.dart';
import 'package:naseem/core/enum/lease_status.dart';
import 'package:naseem/core/widgets/empty_state_view.dart';
import 'package:naseem/core/widgets/error_state_view.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/module/resident/home/view/widgets/resident_dash_card.dart';
import 'package:naseem/module/resident/home/view/widgets/resident_dash_header.dart';
import 'package:naseem/routes/args/resident_lease_details_args.dart';
import 'package:naseem/routes/args/tenant_onboarding_args.dart';
import 'package:naseem/routes/router_path.dart';

import '../../../../core/bloc/cubit/app_cubit.dart';
import '../controller/bloc/resident_details_bloc.dart';
import '../model/resident_lease_details.dart';

class ResidentDashboardScreen extends StatefulWidget {
  const ResidentDashboardScreen({super.key});

  @override
  State<ResidentDashboardScreen> createState() =>
      _ResidentDashboardScreenState();
}

class _ResidentDashboardScreenState extends State<ResidentDashboardScreen> {
  @override
  void initState() {
    super.initState();
    _fetchResidentDetails();
  }

  void _fetchResidentDetails() {
    final residentId = authentication.profile?.id ?? '';
    context.read<ResidentDetailsBloc>().add(
      FetchResidentDetails(residentId: residentId),
    );
  }

  ResidentLeaseDetails? _pickPrimaryLease(List<ResidentLeaseDetails> details) {
    for (final lease in details) {
      if (lease.leaseStatus == LeaseStatus.active) return lease;
    }
    for (final lease in details) {
      if (lease.leaseStatus == LeaseStatus.awaitingMoveIn) return lease;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async => _fetchResidentDetails(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              const ResidentDashHeader(),
              BlocConsumer<ResidentDetailsBloc, ResidentDetailsState>(
                listener: (context, state) {
                  if (state is ResidentDetailsSuccess) {
                    final primaryLease = _pickPrimaryLease(state.details);
                    final appCubit = context.read<AppCubit>();
                    if (primaryLease == null) {
                      appCubit.clearResidentLeaseContext();
                    } else {
                      appCubit.setResidentLeaseContext(
                        leaseId: primaryLease.leaseId,
                        unitId: primaryLease.unitId,
                        communityId: primaryLease.communityId,
                        leaseStartDate: primaryLease.startDate,
                        hasActiveLease:
                            primaryLease.leaseStatus == LeaseStatus.active,
                      );
                    }
                  }
                },
                builder: (context, state) {
                  if (state is ResidentDetailsLoading) {
                    return const SizedBox(
                      height: 250,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (state is ResidentDetailsSuccess) {
                    final primaryLease = _pickPrimaryLease(state.details);

                    if (primaryLease == null) {
                      return const EmptyStateView(
                        message:
                            "No lease details yet. Your unit and lease information will appear here once they're available.",
                        isHalf: true,
                      );
                    }

                    // 1. Awaiting Move-In: Tenant needs to complete or fix onboarding
                    if (primaryLease.needsOnboarding) {
                      return _buildOnboardingActionCard(context, primaryLease);
                    }

                    // 2. Onboarding Submitted: Waiting for Manager Approval
                    if (primaryLease.isWaitingForManagerApproval) {
                      return _buildWaitingApprovalCard(context, primaryLease);
                    }

                    // 3. Manager Approved: Tenant needs to submit Move-In Logistics
                    if (primaryLease.needsMoveInDetails) {
                      return Column(
                        children: [
                          _buildMoveInDetailsCard(context, primaryLease),
                          ResidentDashCard(
                            leaseDetails: primaryLease,
                            onTap: () => _openLeaseDetails(primaryLease),
                          ),
                        ],
                      );
                    }

                    // 4. Active Resident Dashboard (+ Renewal & Move-Out prompts)
                    return Column(
                      children: [
                        if (primaryLease.hasPendingRenewalDecision ||
                            primaryLease.hasRenewalTermsToAccept ||
                            primaryLease.hasActiveRenewal)
                          _buildRenewalPromptCard(context, primaryLease),
                        if (primaryLease.hasActiveMoveOut)
                          _buildMoveOutStatusBanner(context, primaryLease),
                        if (primaryLease.isAwaitingFinalMoveInApproval)
                          _buildAwaitingFinalMoveInApprovalBanner(context)
                        else if (primaryLease.moveInStatus ==
                                LeaseMovementStatus.approved &&
                            primaryLease.preferredMoveInAt != null)
                          _buildScheduledMoveInBanner(context, primaryLease),
                        ResidentDashCard(
                          leaseDetails: primaryLease,
                          onTap: () => _openLeaseDetails(primaryLease),
                        ),
                      ],
                    );
                  }

                  if (state is ResidentDetailsFailed) {
                    return ErrorStateView(
                      retryOnTap: _fetchResidentDetails,
                      isHalf: true,
                      message: state.message,
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openLeaseDetails(ResidentLeaseDetails lease) {
    context.push(
      RouterPath.residentLeaseDetails,
      extra: ResidentLeaseDetailsArgs(leaseDetails: lease),
    );
  }

  Widget _buildOnboardingActionCard(
    BuildContext context,
    ResidentLeaseDetails lease,
  ) {
    final isRejected = lease.moveInStatus == LeaseMovementStatus.rejected;
    final reason = lease.managerRejectionReason?.trim();

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(AppConsts.pSide),
      padding: const EdgeInsets.all(AppConsts.pSide),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConsts.rMedium),
        border: Border.all(
          color: isRejected ? context.error : context.primary,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isRejected
                    ? Icons.error_outline
                    : Icons.assignment_ind_outlined,
                color: isRejected ? context.error : context.primary,
              ),
              const SizedBox(width: AppConsts.pSmall),
              Expanded(
                child: Text(
                  isRejected
                      ? 'Changes Requested on Onboarding'
                      : 'Complete Your Tenant Onboarding',
                  style: context.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isRejected ? context.error : context.secondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConsts.pSmall),
          Text(
            '${lease.communityName} · ${lease.unitName} (${lease.leaseNumber})',
            style: context.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: AppConsts.pMicro),
          if (isRejected && reason != null && reason.isNotEmpty) ...[
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: AppConsts.pMicro),
              padding: const EdgeInsets.all(AppConsts.pSmall),
              decoration: BoxDecoration(
                color: context.error.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(AppConsts.rMacro),
              ),
              child: Text(
                'Manager note: $reason',
                style: context.bodySmall?.copyWith(color: context.error),
              ),
            ),
          ] else
            Text(
              'Verify your personal details, upload your identity documents, add co-occupants, and review your lease agreement.',
              style: context.bodySmall?.copyWith(
                color: context.secondaryContainer,
              ),
            ),
          const SizedBox(height: AppConsts.pMedium),
          CustomButton(
            label: isRejected ? 'Update & Resubmit' : 'Start Onboarding',
            onPressed: () async {
              await context.push(
                RouterPath.tenantOnboarding,
                extra: TenantOnboardingArgs(
                  leaseId: lease.leaseId,
                  movementId: lease.moveInId,
                ),
              );
              if (mounted) _fetchResidentDetails();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildWaitingApprovalCard(
    BuildContext context,
    ResidentLeaseDetails lease,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(AppConsts.pSide),
      padding: const EdgeInsets.all(AppConsts.pLarge),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConsts.rMedium),
        border: Border.all(color: context.surface),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: context.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.hourglass_top_rounded,
              color: context.primary,
              size: 32,
            ),
          ),
          const SizedBox(height: AppConsts.pMedium),
          Text(
            'Waiting for Manager Approval',
            textAlign: TextAlign.center,
            style: context.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppConsts.pSmall),
          Text(
            'Your onboarding submission for ${lease.communityName} · ${lease.unitName} is currently under review by your property manager.',
            textAlign: TextAlign.center,
            style: context.bodyMedium?.copyWith(
              color: context.secondaryContainer,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMoveInDetailsCard(
    BuildContext context,
    ResidentLeaseDetails lease,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(
        AppConsts.pSide,
        AppConsts.pMedium,
        AppConsts.pSide,
        0,
      ),
      padding: const EdgeInsets.all(AppConsts.pSide),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppConsts.rMedium),
        border: Border.all(color: Colors.green.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle_outline, color: Colors.green),
              const SizedBox(width: AppConsts.pSmall),
              Expanded(
                child: Text(
                  'Onboarding Approved!',
                  style: context.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.green.shade800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConsts.pSmall),
          Text(
            'Your lease is now active. Please provide your vehicle details, access card requirements, and preferred move-in date & time.',
            style: context.bodySmall?.copyWith(color: context.secondary),
          ),
          const SizedBox(height: AppConsts.pMedium),
          CustomButton(
            label: 'Complete Move-In Details',
            onPressed: () async {
              await context.push(
                RouterPath.moveInDetails,
                extra: TenantOnboardingArgs(
                  leaseId: lease.leaseId,
                  movementId: lease.moveInId,
                ),
              );
              if (mounted) _fetchResidentDetails();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRenewalPromptCard(
    BuildContext context,
    ResidentLeaseDetails lease,
  ) {
    final isOverdue =
        lease.activeRenewalStatus == LeaseRenewalStatus.responseOverdue;
    final isTermsReady = lease.hasRenewalTermsToAccept;
    final needsDecision = lease.hasPendingRenewalDecision;

    final borderColor = isOverdue ? context.error : context.primary;
    final title = isTermsReady
        ? 'New Lease Renewal Terms Ready'
        : needsDecision
        ? (isOverdue
              ? 'Renewal Confirmation Overdue'
              : 'Lease Renewal Proposal Received')
        : 'Lease Renewal: ${lease.activeRenewalStatus?.label ?? ''}';

    final buttonLabel = isTermsReady
        ? 'Review & Accept Renewal'
        : needsDecision
        ? 'Respond (Renew / Move Out)'
        : 'View Renewal Status';

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(
        AppConsts.pSide,
        AppConsts.pMedium,
        AppConsts.pSide,
        0,
      ),
      padding: const EdgeInsets.all(AppConsts.pMedium),
      decoration: BoxDecoration(
        color: borderColor.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppConsts.rMedium),
        border: Border.all(color: borderColor.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isOverdue ? Icons.warning_amber_rounded : Icons.autorenew_rounded,
                color: borderColor,
              ),
              const SizedBox(width: AppConsts.pSmall),
              Expanded(
                child: Text(
                  title,
                  style: context.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: borderColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          if (needsDecision && lease.renewalProposedRent != null)
            Text(
              'Proposed Rent: AED ${NumberFormat('#,##0.##').format(lease.renewalProposedRent)}'
              '${lease.renewalConfirmationDeadline != null ? ' · Confirm by ${DateFormat('d MMM yyyy').format(lease.renewalConfirmationDeadline!)}' : ''}',
              style: context.bodySmall?.copyWith(color: context.secondary),
            )
          else if (isTermsReady)
            Text(
              'Review your new lease agreement, payment schedule, and submit your renewal cheque.',
              style: context.bodySmall?.copyWith(color: context.secondary),
            ),
          const SizedBox(height: AppConsts.pSmall),
          CustomButton(
            label: buttonLabel,
            onPressed: () async {
              await context.push(
                RouterPath.tenantRenewal,
                extra: ResidentLeaseDetailsArgs(leaseDetails: lease),
              );
              if (mounted) _fetchResidentDetails();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMoveOutStatusBanner(
    BuildContext context,
    ResidentLeaseDetails lease,
  ) {
    final statusLabel =
        lease.activeMoveOutStatus?.label ?? 'Move-Out In Progress';
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(
        AppConsts.pSide,
        AppConsts.pMedium,
        AppConsts.pSide,
        0,
      ),
      padding: const EdgeInsets.all(AppConsts.pMedium),
      decoration: BoxDecoration(
        color: Colors.deepOrange.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppConsts.rSmall),
        border: Border.all(color: Colors.deepOrange.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          const Icon(Icons.exit_to_app_rounded, color: Colors.deepOrange),
          const SizedBox(width: AppConsts.pSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Move-Out Workflow Active',
                  style: context.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.deepOrange,
                  ),
                ),
                Text(
                  'Status: $statusLabel · Lease expires ${DateFormat('d MMM yyyy').format(lease.endDate)}',
                  style: context.bodySmall?.copyWith(color: context.secondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAwaitingFinalMoveInApprovalBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(
        AppConsts.pSide,
        AppConsts.pMedium,
        AppConsts.pSide,
        0,
      ),
      padding: const EdgeInsets.all(AppConsts.pMedium),
      decoration: BoxDecoration(
        color: Colors.indigo.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppConsts.rSmall),
        border: Border.all(color: Colors.indigo.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.verified_outlined, color: Colors.indigo),
          const SizedBox(width: AppConsts.pSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Security Check-In Approved',
                  style: context.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.indigo,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Waiting for final manager approval to complete your move-in.',
                  style: context.bodySmall?.copyWith(color: context.secondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduledMoveInBanner(
    BuildContext context,
    ResidentLeaseDetails lease,
  ) {
    final formatted = DateFormat(
      'EEE, d MMM yyyy · h:mm a',
    ).format(lease.preferredMoveInAt!.toLocal());

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(
        AppConsts.pSide,
        AppConsts.pMedium,
        AppConsts.pSide,
        0,
      ),
      padding: const EdgeInsets.all(AppConsts.pMedium),
      decoration: BoxDecoration(
        color: context.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppConsts.rSmall),
        border: Border.all(color: context.primary.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.event_available_outlined, color: context.primary),
          const SizedBox(width: AppConsts.pSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Move-In Scheduled',
                  style: context.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: context.primary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$formatted · Security has been notified.',
                  style: context.bodySmall?.copyWith(color: context.secondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
