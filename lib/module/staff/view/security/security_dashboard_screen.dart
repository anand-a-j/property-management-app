import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:naseem/core/bloc/cubit/app_cubit.dart';
import 'package:naseem/core/enum/user_role.dart';
import 'package:naseem/core/widgets/drawer/app_drawer.dart';
import 'package:naseem/core/widgets/drawer/drawer_appbar.dart';
import 'package:naseem/module/admin/visitor/controller/bloc/bloc/visitor_list_bloc.dart'
    show VisitorListBloc, GetVisitorsEvent;
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/module/auth/password/view/change_password_screen.dart';
import 'package:naseem/module/staff/view/security/tab/security_requests_tab.dart';
import 'package:naseem/module/staff/view/security/tab/security_visitor_tab.dart';
import 'package:naseem/routes/args/add_visitor_args.dart';

import '../../../../core/core.dart';
import '../../../../core/utils/snackbar_manager.dart';
import '../../../admin/visitor/controller/bloc/visitor_bloc.dart'
    show
        VisitorBloc,
        VisitorState,
        VisitorStatusUpdateFailed,
        VisitorStatusUpdated,
        VisitorSuccess;

class SecurityDashboardScreen extends StatefulWidget {
  const SecurityDashboardScreen({super.key});

  @override
  State<SecurityDashboardScreen> createState() =>
      _SecurityDashboardScreenState();
}

class _SecurityDashboardScreenState extends State<SecurityDashboardScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AppCubit>().resetDrawerForRole(UserRole.security);
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onDrawerSelect(String key) {
    final appCubit = context.read<AppCubit>();
    switch (key) {
      case 'home':
        appCubit.selectDrawerItem(key: key, title: 'Security');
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
      child: BlocListener<VisitorBloc, VisitorState>(
        listener: (context, state) {
          if (state is VisitorSuccess) {
            context.read<VisitorListBloc>().add(
              GetVisitorsEvent(orgId: authentication.profile?.orgId ?? ''),
            );
          } else if (state is VisitorStatusUpdated) {
            Snack.success('Update status successfully!!!');

            context.read<VisitorListBloc>().add(
              GetVisitorsEvent(orgId: authentication.profile?.orgId ?? ''),
            );
          } else if (state is VisitorStatusUpdateFailed) {
            Snack.error(state.message);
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
              DefaultTabController(
                length: 2,
                child: Column(
                  children: [
                    ColoredBox(
                      color: context.secondary,
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: AppConsts.pSide,
                          right: AppConsts.pSide,
                          bottom: 15,
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Hello, ${authentication.profile?.name ?? ''}',
                            style: context.bodyMedium?.copyWith(
                              color: context.secondaryContainer,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const TabBar(
                      tabs: [
                        Tab(text: 'Visitors'),
                        Tab(text: 'Requests'),
                      ],
                    ),

                    Expanded(
                      child: TabBarView(
                        children: [
                          SecurityVisitorTab(
                            orgId: authentication.profile?.orgId ?? '',
                          ),
                          const SecurityRequestsTab(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const ChangePasswordScreen(),
            ],
          ),
          floatingActionButton: isDashboard
              ? FloatingAddButton(
                  title: 'Add Visitor',
                  onTap: () async {
                    final result = await context.push<bool>(
                      '/add-visitor',
                      extra: AddVisitorArgs(isResident: false, isEdit: false),
                    );

                    if (!mounted) return;

                    if (result == true) {
                      // ignore: use_build_context_synchronously
                      context.read<VisitorListBloc>().add(
                        GetVisitorsEvent(
                          orgId: authentication.profile?.orgId ?? '',
                          unitId: null,
                        ),
                      );
                    }
                  },
                )
              : null,
        ),
      ),
    );
  }
}
