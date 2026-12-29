import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/module/admin/lease/controller/repo/lease_move_out_repo.dart';
import 'package:naseem/module/admin/payment/model/deposit_return_record.dart';
import 'package:naseem/module/admin/payment/view/dialog/payment_status_update_dialog.dart';
import 'package:naseem/module/admin/payment/view/dialog/security_deposit_return_sheet.dart';
import 'package:naseem/module/admin/payment/view/widgets/deposit_return_card.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';

import '../../../../../../core/enum/payment_status.dart';
import '../../../../../../core/utils/snackbar_manager.dart';
import '../../../../../../core/widgets/empty_state_view.dart';
import '../../../../../../core/widgets/error_state_view.dart';
import '../../../../../../core/widgets/load_more_button.dart';
import '../../../../../../core/widgets/more_options/more_option_item.dart';
import '../../../../../../core/widgets/more_options/more_options_sheet.dart';
import '../../../../../../core/widgets/stats_card.dart';
import '../../../../../../routes/args/add_payment_args.dart';
import '../../../../../../routes/router_path.dart';
import '../../../../home/controller/cubit/dashboard_stats_cubit.dart';
import '../../../controller/bloc/bloc/payment_list_bloc.dart';
import '../../../controller/bloc/payment_bloc.dart';
import '../../widgets/payment_card.dart';

class PaymentListScreen extends StatefulWidget {
  const PaymentListScreen({
    super.key,
    required this.isFromResident,
    required this.leaseId,
  });

  final bool isFromResident;
  final String? leaseId;

  @override
  State<PaymentListScreen> createState() => _PaymentListScreenState();
}

class _PaymentListScreenState extends State<PaymentListScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final LeaseMoveOutRepo _moveOutRepo = LeaseMoveOutRepo();

  List<DepositReturnRecord> _depositReturns = const [];
  bool _isLoadingDeposits = false;
  String? _depositError;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _fetchPayments();
    _fetchDepositReturns();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _fetchPayments() {
    final orgId = authentication.profile?.orgId ?? '';
    final leaseId = widget.leaseId?.trim();
    final residentId = authentication.profile?.id;

    log('payments: $orgId $leaseId $residentId');

    context.read<PaymentListBloc>().add(
      FetchPaymentsEvent(
        orgId: orgId,
        leaseId: widget.isFromResident ? null : leaseId,
        residentId: widget.isFromResident ? residentId : null,
      ),
    );
  }

  Future<void> _fetchDepositReturns() async {
    final orgId = authentication.profile?.orgId ?? '';
    if (orgId.isEmpty) return;

    setState(() {
      _isLoadingDeposits = true;
      _depositError = null;
    });

    final res = await _moveOutRepo.getDepositReturns(
      orgId: orgId,
      leaseId: widget.isFromResident ? null : widget.leaseId?.trim(),
      residentId: widget.isFromResident ? authentication.profile?.id : null,
    );

    if (!mounted) return;
    setState(() {
      _isLoadingDeposits = false;
      if (res.hasError) {
        _depositError = res.error ?? 'Failed to load deposit returns';
      } else {
        _depositReturns = res.data ?? const [];
      }
    });
  }

  void _loadMore() {
    context.read<PaymentListBloc>().add(
      LoadMorePayments(
        orgId: authentication.profile?.orgId ?? '',
        leaseId: widget.isFromResident ? null : widget.leaseId,
        residentId: widget.isFromResident ? authentication.profile?.id : null,
      ),
    );
  }

  Future<void> _openDepositReturnSheet(DepositReturnRecord record) async {
    final updated = await showSecurityDepositReturnSheet(
      context,
      moveOut: record.moveOut,
      titleSubtitle:
          '${record.leaseNumber} · ${record.residentName} (${record.unitName})',
      isReadOnly: widget.isFromResident,
    );
    if (updated && mounted) {
      _fetchDepositReturns();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PaymentBloc, PaymentState>(
      listener: (context, state) {
        if (state is PaymentStatusUpdated) {
          Snack.success("Payment status updated");
          _fetchPayments();
        } else if (state is PaymentFailed) {
          Snack.error(state.message);
        }
      },
      child: Scaffold(
        body: Column(
          children: [
            if (!widget.isFromResident) ...[
              AppHorizontalPadding(
                child: BlocBuilder<DashboardStatsCubit, DashboardStatsState>(
                  builder: (context, state) {
                    return Row(
                      spacing: 12,
                      children: [
                        Expanded(
                          child: StatCard(
                            title: "Overdue",
                            icon: Icons.event_busy_outlined,
                            iconColor: context.error,
                            bgColor: context.error.withValues(alpha: 0.06),
                            value: "${state.stats.overdueCount}",
                            borderColor: context.error.withValues(alpha: 0.20),
                            titleColor: context.secondary,
                            valueColor: context.error,
                          ),
                        ),
                        Expanded(
                          child: StatCard(
                            title: "Rent Collected",
                            icon: Icons.account_balance_wallet_outlined,
                            iconColor: Colors.teal.shade700,
                            bgColor: Colors.teal.withValues(alpha: 0.06),
                            value: "${state.stats.rentCollected} AED",
                            borderColor: Colors.teal.withValues(alpha: 0.20),
                            titleColor: context.secondary,
                            valueColor: Colors.teal.shade700,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],

            const SizedBox(height: 10),

            TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: 'Payments'),
                Tab(text: 'Deposit Returns'),
              ],
            ),

            const SizedBox(height: 8),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildPaymentsTab(context),
                  _buildDepositReturnsTab(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentsTab(BuildContext context) {
    return BlocBuilder<PaymentListBloc, PaymentListState>(
      builder: (context, state) {
        if (state is PaymentListLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is PaymentListFailed) {
          return ErrorStateView(
            retryOnTap: _fetchPayments,
            message: state.message,
          );
        }

        if (state is PaymentListLoadSuccess) {
          final payments = state.payments;

          if (payments.isEmpty) {
            return const EmptyStateView(message: 'No payments found');
          }

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(
              AppConsts.pSide,
              0,
              AppConsts.pSide,
              50,
            ),
            itemCount: payments.length + 1,
            itemBuilder: (context, index) {
              if (index == payments.length) {
                if (!state.hasMore) {
                  return const SizedBox(height: 20);
                }

                if (state.isLoadingMore) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                return LoadMoreButton(onTap: _loadMore);
              }

              final payment = payments[index];

              return PaymentCard(
                payment: payment,
                onTap: () {
                  if (!widget.isFromResident) {
                    final canEdit =
                        payment.status == PaymentStatus.draft ||
                        payment.status == PaymentStatus.pending ||
                        payment.status == PaymentStatus.bounced;

                    final canUpdateStatus = payment.status
                        .nextStatuses()
                        .isNotEmpty;

                    final canDelete =
                        payment.status != PaymentStatus.paid &&
                        payment.status != PaymentStatus.cancelled;

                    final items = <MoreOptionItem>[];

                    if (canEdit) {
                      items.add(
                        MoreOptionItem(
                          title: 'Edit Payment',
                          icon: Icons.edit_outlined,
                          onTap: () {
                            context.push(
                              RouterPath.addPayment,
                              extra: AddPaymentArgs(
                                isEdit: true,
                                payment: payment,
                              ),
                            );
                          },
                        ),
                      );
                    }

                    if (canUpdateStatus) {
                      items.add(
                        MoreOptionItem(
                          title: 'Update Payment Status',
                          icon: Icons.sync_outlined,
                          onTap: () {
                            showPaymentStatusUpdateDialog(
                              context,
                              payment,
                            );
                          },
                        ),
                      );
                    }

                    if (canDelete) {
                      items.add(
                        MoreOptionItem(
                          title: 'Delete Payment',
                          icon: Icons.delete_outline_rounded,
                          isDestructive: true,
                          confirmTitle: 'Delete Payment?',
                          confirmMessage:
                              'Are you sure you want to delete payment ${payment.paymentNumber}?',
                          onTap: () {
                            context.read<PaymentBloc>().add(
                              DeletePaymentEvent(
                                paymentId: payment.id,
                                currentStatus: payment.status,
                              ),
                            );
                          },
                        ),
                      );
                    }

                    if (items.isNotEmpty) {
                      MoreOptionsBottomSheet.show(
                        context: context,
                        items: items,
                      );
                    }
                  }
                },
              );
            },
          );
        }

        return const EmptyStateView(message: 'No payments found');
      },
    );
  }

  Widget _buildDepositReturnsTab(BuildContext context) {
    if (_isLoadingDeposits && _depositReturns.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_depositError != null && _depositReturns.isEmpty) {
      return ErrorStateView(
        retryOnTap: _fetchDepositReturns,
        message: _depositError!,
      );
    }

    if (_depositReturns.isEmpty) {
      return RefreshIndicator(
        onRefresh: _fetchDepositReturns,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: const [
            SizedBox(height: 80),
            EmptyStateView(message: 'No security deposit returns found'),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _fetchDepositReturns,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          AppConsts.pSide,
          0,
          AppConsts.pSide,
          50,
        ),
        itemCount: _depositReturns.length,
        itemBuilder: (context, index) {
          final record = _depositReturns[index];
          return DepositReturnCard(
            record: record,
            onTap: () => _openDepositReturnSheet(record),
          );
        },
      ),
    );
  }
}
