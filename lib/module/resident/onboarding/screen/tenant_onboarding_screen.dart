import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/enum/lease_movement_status.dart';
import 'package:naseem/core/utils/snackbar_manager.dart';
import 'package:naseem/core/widgets/error_state_view.dart';
import 'package:naseem/core/widgets/reason_dialog_body.dart';
import 'package:naseem/core/widgets/status_tag.dart';
import 'package:naseem/module/admin/lease/controller/blocs/bloc/lease_movement_bloc.dart';
import 'package:naseem/module/admin/lease/model/tenant_onboarding_data.dart';
import 'package:naseem/module/admin/resident/controller/bloc/bloc/residient_list_bloc.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/module/resident/home/controller/bloc/resident_details_bloc.dart';
import 'package:naseem/routes/router_path.dart';

import '../controller/bloc/tenant_onboarding_bloc.dart';
import 'tab/co_occupants_tab.dart';
import 'tab/identity_verification_tab.dart';
import 'tab/lease_review_tab.dart';
import 'tab/personal_details_tab.dart';

class TenantOnboardingScreen extends StatefulWidget {
  const TenantOnboardingScreen({
    super.key,
    required this.leaseId,
    this.movementId,
    this.isReadOnly = false,
  });

  final String leaseId;
  final String? movementId;
  final bool isReadOnly;

  @override
  State<TenantOnboardingScreen> createState() => _TenantOnboardingScreenState();
}

class _TenantOnboardingScreenState extends State<TenantOnboardingScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadData();
  }

  void _loadData() {
    context.read<TenantOnboardingBloc>().add(
      LoadTenantOnboarding(
        leaseId: widget.leaseId,
        movementId: widget.movementId,
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  TenantOnboardingData? _extractData(TenantOnboardingState state) {
    if (state is TenantOnboardingLoaded) return state.data;
    if (state is TenantOnboardingSaving) return state.data;
    if (state is TenantOnboardingStepSaved) return state.data;
    if (state is TenantOnboardingSubmitted) return state.data;
    if (state is TenantMoveInLogisticsSubmitted) return state.data;
    if (state is TenantOnboardingFailed) return state.data;
    return null;
  }

  void _approveByManager(TenantOnboardingData data) {
    final managerId = authentication.profile?.id ?? '';
    if (managerId.isEmpty) return;

    context.read<LeaseMovementBloc>().add(
      ApproveOnboardingByManagerEvent(
        movementId: data.movement.id,
        managerId: managerId,
      ),
    );
  }

  Future<void> _rejectByManager(TenantOnboardingData data) async {
    final managerId = authentication.profile?.id ?? '';
    if (managerId.isEmpty) return;

    final reason = await showDialog<String>(
      context: context,
      builder: (_) => const ReasonDialogBody(
        title: 'Request Changes',
        cancelTitle: 'Cancel',
        submitTitle: 'Reject',
        isWarning: true,
      ),
    );

    if (reason == null || !mounted) return;

    context.read<LeaseMovementBloc>().add(
      RejectOnboardingByManagerEvent(
        movementId: data.movement.id,
        leaseId: data.lease.id,
        managerId: managerId,
        reason: reason,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<TenantOnboardingBloc, TenantOnboardingState>(
          listener: (context, state) {
            if (state is TenantOnboardingStepSaved) {
              Snack.success(state.message);
              switch (state.step) {
                case TenantOnboardingStep.personalDetails:
                  _tabController.animateTo(1);
                case TenantOnboardingStep.identityVerification:
                  _tabController.animateTo(2);
                case TenantOnboardingStep.coOccupants:
                  _tabController.animateTo(3);
              }
            } else if (state is TenantOnboardingSubmitted) {
              Snack.success(state.message);
              final residentId = authentication.profile?.id ?? '';
              if (residentId.isNotEmpty) {
                context.read<ResidentDetailsBloc>().add(
                  FetchResidentDetails(residentId: residentId),
                );
              }
              if (context.mounted) {
                context.pushReplacement(RouterPath.waitingApproval);
              }
            } else if (state is TenantOnboardingFailed && state.data != null) {
              Snack.error(state.message);
            }
          },
        ),
        BlocListener<LeaseMovementBloc, LeaseMovementState>(
          listener: (context, state) {
            if (!widget.isReadOnly) return;

            if (state is LeaseMovementActionSuccess) {
              Snack.success(state.message);
              final orgId = authentication.profile?.orgId ?? '';
              if (orgId.isNotEmpty) {
                context.read<ResidentListBloc>().add(
                  FetchResidents(orgId: orgId),
                );
              }
              if (context.mounted) {
                context.pop(true);
              }
            } else if (state is LeaseMovementFailed) {
              Snack.error(state.message);
            }
          },
        ),
      ],
      child: BlocBuilder<TenantOnboardingBloc, TenantOnboardingState>(
        builder: (context, state) {
          final data = _extractData(state);

          return Scaffold(
            appBar: CustomAppBar(
              title: widget.isReadOnly
                  ? 'Onboarding Review'
                  : 'Tenant Onboarding',
              leadingOnTap: () => Navigator.of(context).pop(),
              actions: data == null
                  ? null
                  : [
                      Padding(
                        padding: const EdgeInsets.only(right: AppConsts.pMedium),
                        child: Center(
                          child: StatusTag(
                            status: data.movement.status.label,
                            color: data.movement.status.color,
                          ),
                        ),
                      ),
                    ],
            ),
            body: _buildBody(context, state, data),
            bottomNavigationBar: _buildManagerReviewBar(context, data),
          );
        },
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    TenantOnboardingState state,
    TenantOnboardingData? data,
  ) {
    if (state is TenantOnboardingLoading && data == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is TenantOnboardingFailed && data == null) {
      return ErrorStateView(
        message: state.message,
        retryOnTap: _loadData,
      );
    }

    if (data == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final rejectionReason = data.movement.managerRejectionReason?.trim();
    final showRejectionBanner =
        data.movement.status == LeaseMovementStatus.rejected &&
        rejectionReason != null &&
        rejectionReason.isNotEmpty;

    return Column(
      children: [
        if (showRejectionBanner)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(
              AppConsts.pSide,
              AppConsts.pSmall,
              AppConsts.pSide,
              0,
            ),
            padding: const EdgeInsets.all(AppConsts.pSmall),
            decoration: BoxDecoration(
              color: context.error.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppConsts.rMacro),
              border: Border.all(
                color: context.error.withValues(alpha: 0.4),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_outline, color: context.error, size: 20),
                const SizedBox(width: AppConsts.pSmall),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Changes Requested by Manager',
                        style: context.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: context.error,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        rejectionReason,
                        style: context.bodySmall?.copyWith(
                          color: context.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

        TabBar(
          controller: _tabController,
          isScrollable: false,
          tabs: const [
            Tab(text: 'Personal'),
            Tab(text: 'Identity'),
            Tab(text: 'Occupants'),
            Tab(text: 'Lease'),
          ],
        ),

        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              PersonalDetailsTab(data: data, isReadOnly: widget.isReadOnly),
              IdentityVerificationTab(
                data: data,
                isReadOnly: widget.isReadOnly,
              ),
              CoOccupantsTab(data: data, isReadOnly: widget.isReadOnly),
              LeaseReviewTab(data: data, isReadOnly: widget.isReadOnly),
            ],
          ),
        ),
      ],
    );
  }

  Widget? _buildManagerReviewBar(
    BuildContext context,
    TenantOnboardingData? data,
  ) {
    if (!widget.isReadOnly || data == null) return null;
    if (data.movement.status != LeaseMovementStatus.submitted) return null;

    final isActionLoading = context.select<LeaseMovementBloc, bool>(
      (bloc) => bloc.state is LeaseMovementActionLoading,
    );

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(
          AppConsts.pSide,
          AppConsts.pSmall,
          AppConsts.pSide,
          AppConsts.pMedium,
        ),
        decoration: BoxDecoration(
          color: context.onPrimary,
          border: Border(
            top: BorderSide(color: context.surface.withValues(alpha: 0.5)),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: isActionLoading ? null : () => _rejectByManager(data),
                style: OutlinedButton.styleFrom(
                  foregroundColor: context.error,
                  side: BorderSide(color: context.error),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppConsts.rSmall),
                  ),
                ),
                child: const Text('Reject'),
              ),
            ),
            const SizedBox(width: AppConsts.pMedium),
            Expanded(
              child: CustomButton(
                label: 'Approve',
                isLoading: isActionLoading,
                onPressed: () => _approveByManager(data),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
