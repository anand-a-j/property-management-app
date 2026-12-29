import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:naseem/core/widgets/error_state_view.dart';
import 'package:naseem/core/enum/lease_status.dart';
import 'package:naseem/module/admin/lease/controller/blocs/bloc/active_lease_bloc.dart';
import 'package:naseem/module/admin/lease/controller/blocs/bloc/lease_list_bloc.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/routes/args/lease_move_out_args.dart';
import 'package:naseem/routes/args/lease_renewal_args.dart';
import 'package:naseem/module/admin/unit/view/unit_details/widgets/current_resident_card.dart';
import 'package:naseem/module/admin/unit/view/unit_details/widgets/no_active_lease_card.dart';
import 'package:naseem/module/admin/unit/view/unit_details/widgets/unit_lease_history_list_view.dart';

import '../../../../../../core/core.dart';
import '../../../../../../routes/args/lease_details_args.dart'
    show LeaseDetailsArgs;
import '../../../../../../routes/router_path.dart';
import '../../../../community/model/community.dart';

import '../../../model/unit.dart';

class UnitOverviewTab extends StatelessWidget {
  const UnitOverviewTab({
    super.key,
    required this.unit,
    required this.community,
  });

  final Unit unit;
  final Community community;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConsts.pSide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Current Resident',
            style: context.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: AppConsts.pMedium),

          _ActiveLeaseBody(unit: unit, community: community),

          const SizedBox(height: AppConsts.pSide),

          Text(
            'Lease History',
            style: context.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: AppConsts.pMedium),

          UnitLeaseHistoryListView(unit: unit, community: community),
        ],
      ),
    );
  }
}

class _ActiveLeaseBody extends StatelessWidget {
  const _ActiveLeaseBody({required this.unit, required this.community});

  final Unit unit;
  final Community community;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActiveLeaseBloc, ActiveLeaseState>(
      builder: (context, state) {
        if (state is ActiveLeaseLoading) {
          return const SizedBox(
            height: 240,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is ActiveLeaseSuccess) {
          if (state.lease == null) {
            return NoActiveLeaseCard(unit: unit);
          } else {
            final lease = state.lease!;
            return Column(
              children: [
                GestureDetector(
                  onTap: () {
                    context.push(
                      RouterPath.leaseDetails,
                      extra: LeaseDetailsArgs(
                        lease: lease,
                        unit: unit,
                        community: community,
                      ),
                    );
                  },
                  child: CurrentResidentCard(lease: lease),
                ),
                if (lease.status == LeaseStatus.active) ...[
                  const SizedBox(height: AppConsts.pSmall),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            await context.push(
                              RouterPath.leaseRenewal,
                              extra: LeaseRenewalArgs(
                                lease: lease,
                                unitName: unit.name ?? '',
                                communityName: community.name ?? '',
                              ),
                            );
                            if (context.mounted) {
                              final orgId = authentication.profile?.orgId ?? '';
                              context.read<ActiveLeaseBloc>().add(
                                GetActiveLease(
                                  orgId: orgId,
                                  unitId: unit.id ?? '',
                                ),
                              );
                              context.read<LeaseListBloc>().add(
                                GetLeases(
                                  orgId: orgId,
                                  unitId: unit.id,
                                  searchQuery: '',
                                  isDraftOnly: false,
                                ),
                              );
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: context.primary,
                            side: BorderSide(color: context.primary),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppConsts.rSmall,
                              ),
                            ),
                          ),
                          icon: const Icon(Icons.autorenew_rounded, size: 18),
                          label: const Text('Renewal'),
                        ),
                      ),
                      const SizedBox(width: AppConsts.pSmall),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            await context.push(
                              RouterPath.leaseMoveOut,
                              extra: LeaseMoveOutArgs(
                                lease: lease,
                                unitName: unit.name ?? '',
                                communityName: community.name ?? '',
                              ),
                            );
                            if (context.mounted) {
                              final orgId = authentication.profile?.orgId ?? '';
                              context.read<ActiveLeaseBloc>().add(
                                GetActiveLease(
                                  orgId: orgId,
                                  unitId: unit.id ?? '',
                                ),
                              );
                              context.read<LeaseListBloc>().add(
                                GetLeases(
                                  orgId: orgId,
                                  unitId: unit.id,
                                  searchQuery: '',
                                  isDraftOnly: false,
                                ),
                              );
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: context.error,
                            side: BorderSide(color: context.error),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppConsts.rSmall,
                              ),
                            ),
                          ),
                          icon: const Icon(Icons.exit_to_app_rounded, size: 18),
                          label: const Text('Move-Out'),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            );
          }
        }

        if (state is ActiveLeaseFailed) {
          return ErrorStateView(
            isHalf: true,
            message: state.message,
            retryOnTap: () {
              // Need orgId/unitId here if this widget owns the retry.
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
