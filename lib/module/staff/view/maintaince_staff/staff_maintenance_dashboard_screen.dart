import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naseem/core/bloc/cubit/app_cubit.dart';
import 'package:naseem/core/enum/user_role.dart';
import 'package:naseem/core/widgets/drawer/app_drawer.dart';
import 'package:naseem/core/widgets/drawer/drawer_appbar.dart';
import 'package:naseem/core/widgets/empty_state_view.dart';
import 'package:naseem/core/widgets/error_state_view.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/module/auth/password/view/change_password_screen.dart';

import '../../../../core/core.dart';
import '../../../../core/utils/snackbar_manager.dart';
import '../../../admin/maintainence/view/list/widgets/maintenance_card.dart';
import '../../controller/maintaince_staff/bloc/maintenance_staff_bloc.dart';
import '../../controller/maintaince_staff/bloc/status/maintenance_status_bloc.dart';
import 'sheet/show_maintenance_update_sheet.dart';
import 'widgets/maintenance_dashboard_header.dart';

class StaffMaintenanceDashboardScreen extends StatefulWidget {
  const StaffMaintenanceDashboardScreen({super.key});

  @override
  State<StaffMaintenanceDashboardScreen> createState() =>
      _StaffMaintenanceDashboardScreenState();
}

class _StaffMaintenanceDashboardScreenState
    extends State<StaffMaintenanceDashboardScreen> {
  final ScrollController _scrollController = ScrollController();
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<AppCubit>().resetDrawerForRole(UserRole.maintenance);
      context.read<MaintenanceStaffBloc>().add(
        FetchStaffMaintenanceList(orgId: authentication.profile?.orgId ?? ''),
      );
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    if (_scrollController.position.extentAfter < 250) {
      context.read<MaintenanceStaffBloc>().add(
        LoadMoreStaffMaintenanceList(
          orgId: authentication.profile?.orgId ?? '',
        ),
      );
    }
  }

  void _retry() {
    context.read<MaintenanceStaffBloc>().add(
      FetchStaffMaintenanceList(orgId: authentication.profile?.orgId ?? ''),
    );
  }

  void _onDrawerSelect(String key) {
    final appCubit = context.read<AppCubit>();
    switch (key) {
      case 'home':
        appCubit.selectDrawerItem(key: key, title: 'Maintenance');
        setState(() => _currentPage = 0);
        _pageController.jumpToPage(0);
        break;
      case 'change_password':
        appCubit.selectDrawerItem(key: key, title: 'Change Password');
        setState(() => _currentPage = 1);
        _pageController.jumpToPage(1);
        break;
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDashboard = _currentPage == 0;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        CustomDialog.confirmationDialog(
          context: context,
          title: 'Exit',
          subTitle: 'Are you sure you want to exit the app?',
          cancelTitle: 'No',
          sumbitTitle: 'Yes',
          cancelOnTap: () => Navigator.pop(context),
          sumbitOnTap: () {
            Navigator.pop(context);
            SystemNavigator.pop();
          },
        );
      },
      child: BlocListener<MaintenanceStatusBloc, MaintenanceStatusState>(
        listener: (context, state) {
          if (state is MaintenanceStatusSuccess) {
            Snack.success('Maintenance status updated successfully');
            context.read<MaintenanceStaffBloc>().add(
              FetchStaffMaintenanceList(
                orgId: authentication.profile?.orgId ?? '',
              ),
            );
          } else if (state is MaintenanceStatusFailed) {
            Snack.error(state.errorMessage);
          }
        },
        child: Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          drawerEnableOpenDragGesture: true,
          appBar: DrawerAppBar(
            backgroundColor: isDashboard ? context.secondary : null,
            foregroundColor: isDashboard ? context.onPrimary : null,
          ),
          drawer: AppDrawer(onSelect: _onDrawerSelect),
          body: PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            allowImplicitScrolling: false,
            children: [
              SafeArea(
                child: BlocBuilder<MaintenanceStaffBloc, MaintenanceStaffState>(
                  builder: (context, state) {
                    if (state is MaintenanceStaffLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is MaintenanceStaffFailed) {
                      return ErrorStateView(
                        retryOnTap: _retry,
                        message: state.message,
                      );
                    }

                    if (state is MaintenanceStaffSuccess) {
                      return RefreshIndicator(
                        onRefresh: () async => _retry(),
                        child: CustomScrollView(
                          controller: _scrollController,
                          physics: const AlwaysScrollableScrollPhysics(),
                          slivers: [
                            SliverToBoxAdapter(
                              child: MaintenanceDashboardHeader(
                                overview: state.overview,
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  AppConsts.pSide,
                                  AppConsts.pSide,
                                  AppConsts.pSide,
                                  AppConsts.pSmall,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'Maintenance Requests',
                                        style: context.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '${state.overview.maintenanceList.length} tickets',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (state.overview.maintenanceList.isEmpty)
                              const SliverFillRemaining(
                                hasScrollBody: false,
                                child: EmptyStateView(message: 'No tickets'),
                              )
                            else
                              SliverPadding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppConsts.pSide,
                                ),
                                sliver: SliverList(
                                  delegate: SliverChildBuilderDelegate(
                                    (context, index) {
                                      final request =
                                          state.overview.maintenanceList[index];

                                      return GestureDetector(
                                        onTap: () async {
                                          showMaintenanceStatusUpdateSheet(
                                            context,
                                            request,
                                            false,
                                          );
                                        },
                                        child: MaintenanceCard(
                                          maintenanceRequest: request,
                                        ),
                                      );
                                    },
                                    childCount:
                                        state.overview.maintenanceList.length,
                                  ),
                                ),
                              ),
                            if (state.isLoadingMore)
                              const SliverToBoxAdapter(
                                child: Padding(
                                  padding: EdgeInsets.all(AppConsts.pSide),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                ),
                              ),
                            const SliverToBoxAdapter(
                              child: SizedBox(height: AppConsts.pSide),
                            ),
                          ],
                        ),
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
              const ChangePasswordScreen(),
            ],
          ),
        ),
      ),
    );
  }
}
