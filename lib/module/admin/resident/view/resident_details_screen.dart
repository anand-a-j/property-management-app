import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:naseem/module/admin/resident/model/resident_list_response.dart';
import 'package:naseem/module/admin/resident/view/tab/resident_details_lease_list_view.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/routes/args/tenant_onboarding_args.dart';
import 'package:naseem/routes/router_path.dart';

import '../../../../core/core.dart';
import 'tab/resident_visitors_list_view.dart';
import 'widgets/resident_header_card.dart';

class ResidentDetailsScreen extends StatefulWidget {
  const ResidentDetailsScreen({super.key, required this.resident});

  final ResidentListResponse resident;

  @override
  State<ResidentDetailsScreen> createState() => _ResidentDetailsScreenState();
}

class _ResidentDetailsScreenState extends State<ResidentDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _openOnboardingReview() {
    final leaseId = widget.resident.latestLeaseId;
    if (leaseId == null || leaseId.isEmpty) return;

    context.push(
      RouterPath.tenantOnboarding,
      extra: TenantOnboardingArgs(
        leaseId: leaseId,
        movementId: widget.resident.latestMoveInId,
        isReadOnly: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasOnboardingRecord =
        widget.resident.latestLeaseId != null &&
        widget.resident.latestMoveInId != null;
    final needsReview = widget.resident.isOnboardingReadyForReview;

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Resident',
        leadingOnTap: () => Navigator.pop(context),
      ),
      body: Column(
        children: [
          ResidentHeaderCard(resident: widget.resident),

          if (hasOnboardingRecord)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppConsts.pSide,
                0,
                AppConsts.pSide,
                AppConsts.pSmall,
              ),
              child: needsReview
                  ? CustomButton(
                      label: 'Review Onboarding Submission',
                      onPressed: _openOnboardingReview,
                    )
                  : SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _openOnboardingReview,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: context.primary,
                          side: BorderSide(color: context.primary),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppConsts.rSmall,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.fact_check_outlined),
                        label: const Text('View Onboarding Details'),
                      ),
                    ),
            ),

          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Leases'),
              Tab(text: 'Visitors'),
            ],
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                ResidentDetailsLeaseListView(
                  residentId: widget.resident.profile.id,
                ),

                ResidentVisitorsListView(
                  orgId: authentication.profile?.orgId ?? '',
                  residentId: widget.resident.profile.id,
                  unitId: widget.resident.currentUnitId ?? '',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
