import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naseem/core/enum/user_role.dart';
import 'package:naseem/core/widgets/drawer/drawer_appbar.dart';
import 'package:naseem/module/admin/community/view/community_list_screen.dart';
import 'package:naseem/module/admin/home/view/admin_dashboard_screen.dart';
import 'package:naseem/module/admin/lease/view/list/lease_list_screen.dart';
import 'package:naseem/module/admin/payment/view/screen/list/payment_list_screen.dart';
import 'package:naseem/module/admin/resident/view/resident_list_screen.dart';
import 'package:naseem/module/admin/visitor/view/list/visitor_list_screen.dart';
import 'package:naseem/module/auth/password/view/change_password_screen.dart';

import '../../../../core/bloc/cubit/app_cubit.dart';
import '../../../../core/core.dart';
import '../../../../core/widgets/drawer/app_drawer.dart';
import '../../../staff/view/staff_list/staff_list_screen.dart';
import '../../maintainence/view/list/maintenance_list_screen.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AppCubit>().resetDrawerForRole(UserRole.manager);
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
              children: const [
                AdminDashboardScreen(),
                CommunityListScreen(),
                ResidentListScreen(),
                PaymentListScreen(isFromResident: false, leaseId: null),
                MaintenanceListScreen(isFromResident: false, unitId: null),
                StaffListScreen(isSelectionMode: false),
                VisitorListScreen(),
                LeaseListScreen(),
                ChangePasswordScreen(),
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
        appCubit.selectDrawerItem(key: key, title: 'Dashboard');
        _onIndexChanged(0);
        break;

      case 'community':
        appCubit.selectDrawerItem(key: key, title: 'Community');
        _onIndexChanged(1);
        break;

      case 'residents':
        appCubit.selectDrawerItem(key: key, title: 'Residents');
        _onIndexChanged(2);
        break;

      case 'payments':
        appCubit.selectDrawerItem(key: key, title: 'Payments');
        _onIndexChanged(3);
        break;

      case 'maintenance':
        appCubit.selectDrawerItem(key: key, title: 'Maintenance');
        _onIndexChanged(4);
        break;

      case 'staffs':
        appCubit.selectDrawerItem(key: key, title: 'Staff');
        _onIndexChanged(5);
        break;

      case 'visitors':
        appCubit.selectDrawerItem(key: key, title: 'Visitors');
        _onIndexChanged(6);
        break;

      case 'leases':
        appCubit.selectDrawerItem(key: key, title: 'Leases');
        _onIndexChanged(7);
        break;

      case 'change_password':
        appCubit.selectDrawerItem(key: key, title: 'Change Password');
        _onIndexChanged(8);
        break;
    }
  }
}
