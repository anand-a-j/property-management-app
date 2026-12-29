import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:naseem/module/admin/community/model/community.dart';
import 'package:naseem/module/admin/lease/model/lease.dart';
import 'package:naseem/module/admin/lease/view/details/widgets/lease_details_card.dart';
import 'package:naseem/module/admin/lease/view/details/widgets/lease_history_stepper.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/routes/args/add_payment_args.dart';
import 'package:naseem/routes/args/lease_move_out_args.dart';
import 'package:naseem/routes/args/lease_renewal_args.dart';
import 'package:naseem/routes/router_path.dart';

import '../../../../../core/core.dart';
import '../../../../../core/enum/lease_status.dart';
import '../../../../../core/widgets/empty_state_view.dart';
import '../../../unit/model/unit.dart';
import 'tab/lease_payment_tab.dart';

class LeaseDetailsScreen extends StatefulWidget {
  const LeaseDetailsScreen({
    super.key,
    required this.lease,
    required this.unit,
    required this.community,
    required this.isFromResident,
  });

  final Lease lease;
  final Unit unit;
  final Community community;
  final bool isFromResident;

  @override
  State<LeaseDetailsScreen> createState() => _LeaseDetailsScreenState();
}

class _LeaseDetailsScreenState extends State<LeaseDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _selectedIndex = 0;
  int _refreshTick = 0;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (_selectedIndex != _tabController.index) {
      setState(() {
        _selectedIndex = _tabController.index;
      });
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDraft = widget.lease.status == LeaseStatus.draft;
    final canAddPayment =
        !isDraft && widget.lease.status != LeaseStatus.awaitingMoveIn;

    return Scaffold(
      appBar: CustomAppBar(
        leadingOnTap: () => Navigator.pop(context),
        title: 'Lease',
      ),
      body: Column(
        children: [
          LeaseDetailsCard(
            lease: widget.lease,
            unit: widget.unit,
            community: widget.community,
          ),

          if (!widget.isFromResident &&
              widget.lease.status == LeaseStatus.active)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppConsts.pSide,
                0,
                AppConsts.pSide,
                AppConsts.pSmall,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        context.push(
                          RouterPath.leaseRenewal,
                          extra: LeaseRenewalArgs(
                            lease: widget.lease,
                            unitName: widget.unit.name ?? '',
                            communityName: widget.community.name ?? '',
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: context.primary,
                        side: BorderSide(color: context.primary),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppConsts.rSmall),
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
                            lease: widget.lease,
                            unitName: widget.unit.name ?? '',
                            communityName: widget.community.name ?? '',
                          ),
                        );
                        if (mounted) {
                          setState(() => _refreshTick++);
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: context.error,
                        side: BorderSide(color: context.error),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppConsts.rSmall),
                        ),
                      ),
                      icon: const Icon(Icons.exit_to_app_rounded, size: 18),
                      label: const Text('Move-Out'),
                    ),
                  ),
                ],
              ),
            ),

          if (isDraft)
            const Expanded(
              child: EmptyStateView(
                message:
                    'Lease history and payments will be available once this lease is activated.',
              ),
            )
          else ...[
            TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: 'History'),
                Tab(text: 'Payments'),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  LeaseHistoryStepper(
                    key: ValueKey('history_$_refreshTick'),
                    lease: widget.lease,
                    currentUserId: authentication.profile?.id ?? '',
                    isFromResident: widget.isFromResident,
                    unitName: widget.unit.name ?? '',
                    communityName: widget.community.name ?? '',
                  ),
                  LeasePaymentsTab(
                    key: ValueKey('payments_$_refreshTick'),
                    orgId: authentication.profile?.orgId ?? '',
                    leaseId: widget.lease.id,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
      floatingActionButton: canAddPayment && _selectedIndex == 1
          ? FloatingAddButton(
              title: "Add Payment",
              onTap: () {
                context.push(
                  RouterPath.addPayment,
                  extra: AddPaymentArgs(
                    lease: widget.lease,
                    unit: widget.unit,
                    community: widget.community,
                  ),
                );
              },
            )
          : null,
    );
  }
}
