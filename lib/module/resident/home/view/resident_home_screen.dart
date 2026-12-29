import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naseem/core/enum/user_role.dart';
import 'package:naseem/module/admin/visitor/view/list/visitor_list_screen.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/module/auth/password/view/change_password_screen.dart';
import 'package:naseem/module/resident/home/view/resident_dashboard_screen.dart';

import '../../../../core/bloc/cubit/app_cubit.dart';
import '../../../../core/core.dart';
import '../../../../core/widgets/drawer/app_drawer.dart';
import '../../../../core/widgets/drawer/drawer_appbar.dart';
import '../../../admin/maintainence/view/list/maintenance_list_screen.dart';
import '../../../admin/payment/view/screen/list/payment_list_screen.dart';

class ResidentHomeScreen extends StatefulWidget {
  const ResidentHomeScreen({super.key});

  @override
  State<ResidentHomeScreen> createState() => _ResidentHomeScreenState();
}

class _ResidentHomeScreenState extends State<ResidentHomeScreen> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AppCubit>().resetDrawerForRole(UserRole.resident);
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onIndexChanged(int newIndex) {
    _pageController.jumpToPage(newIndex);
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppCubit>().state;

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
          cancelOnTap: () {
            Navigator.pop(context);
          },
          sumbitOnTap: () {
            Navigator.pop(context);
            SystemNavigator.pop();
          },
        );
      },
      child: ColoredBox(
        color: context.onPrimary,
        child: SafeArea(
          child: Scaffold(
            drawerEnableOpenDragGesture: true,
            appBar: const DrawerAppBar(),
            drawer: AppDrawer(onSelect: _onDrawerSelect),
            body: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              allowImplicitScrolling: false,
              children: [
                const ResidentDashboardScreen(),

                VisitorListScreen(
                  residentId: authentication.profile?.id,
                  unitId: appState.unitId,
                  leaseId: appState.leaseId,
                  hasActiveLease: appState.hasActiveLease,
                ),

                const PaymentListScreen(
                  isFromResident: true,
                  leaseId: null,
                ),

                const MaintenanceListScreen(
                  isFromResident: true,
                  unitId: null,
                ),

                const ChangePasswordScreen(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onDrawerSelect(String key) {
    final appCubit = context.read<AppCubit>();

    switch (key) {
      case 'home':
        appCubit.selectDrawerItem(key: key, title: 'Home');
        _onIndexChanged(0);
        break;

      case 'visitors':
        appCubit.selectDrawerItem(key: key, title: 'Visitors');
        _onIndexChanged(1);
        break;

      case 'payments':
        appCubit.selectDrawerItem(key: key, title: 'Payments');
        _onIndexChanged(2);
        break;

      case 'maintenance':
        appCubit.selectDrawerItem(key: key, title: 'Maintenance');
        _onIndexChanged(3);
        break;

      case 'change_password':
        appCubit.selectDrawerItem(key: key, title: 'Change Password');
        _onIndexChanged(4);
        break;
    }
  }
}
