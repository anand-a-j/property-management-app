import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:naseem/core/enum/lease_status.dart';
import 'package:naseem/core/widgets/empty_state_view.dart';
import 'package:naseem/core/widgets/error_state_view.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/module/resident/home/view/widgets/resident_dash_card.dart';
import 'package:naseem/module/resident/home/view/widgets/resident_dash_header.dart';
import 'package:naseem/routes/args/resident_lease_details_args.dart';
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
    final residentId = authentication.profile?.id ?? "";
    context.read<ResidentDetailsBloc>().add(
      FetchResidentDetails(residentId: residentId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ResidentDashHeader(),
          BlocBuilder<ResidentDetailsBloc, ResidentDetailsState>(
            builder: (context, state) {
              if (state is ResidentDetailsLoading) {
                return SizedBox(
                  height: 250,
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (state is ResidentDetailsSuccess) {
                final activeLease = state.details
                    .cast<ResidentLeaseDetails?>()
                    .firstWhere(
                      (lease) => lease?.leaseStatus == LeaseStatus.active,
                      orElse: () => null,
                    );

                if (activeLease != null) {
                  context.read<AppCubit>().setResidentLeaseContext(
                    leaseId: activeLease.leaseId,
                    unitId: activeLease.unitId,
                    communityId: activeLease.communityId,
                    leaseStartDate: activeLease.startDate,
                  );

                  return ResidentDashCard(
                    leaseDetails: activeLease,
                    onTap: () {
                      context.push(
                        RouterPath.residentLeaseDetails,
                        extra: ResidentLeaseDetailsArgs(
                          leaseDetails: activeLease,
                        ),
                      );
                    },
                  );
                }
                return EmptyStateView(
                  message:
                      "No lease details yet. Your unit and lease information will appear here once they're available.",
                  isHalf: true,
                );
              }

              if (state is ResidentDetailsFailed) {
                return ErrorStateView(
                  retryOnTap: () {
                    _fetchResidentDetails();
                  },
                  isHalf: true,
                  message: state.message,
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}
