import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:naseem/core/widgets/error_state_view.dart';
import 'package:naseem/module/admin/lease/controller/blocs/bloc/active_lease_bloc.dart';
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
            return GestureDetector(
              onTap: () {
                context.push(
                  RouterPath.leaseDetails,
                  extra: LeaseDetailsArgs(
                    lease: state.lease!,
                    unit: unit,
                    community: community,
                  ),
                );
              },

              child: CurrentResidentCard(lease: state.lease!),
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
