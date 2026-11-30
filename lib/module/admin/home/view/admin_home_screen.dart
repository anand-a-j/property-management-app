import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naseem/module/admin/community/view/community_list_screen.dart';
import 'package:naseem/module/admin/home/view/admin_dashboard_screen.dart';
import 'package:naseem/module/admin/payment/view/screen/list/payment_list_screen.dart';
import 'package:naseem/module/admin/resident/view/resident_list_screen.dart';
import 'package:naseem/module/admin/settings/view/settings_screen.dart';

import '../../../../core/bloc/cubit/app_cubit.dart';
import '../../../../core/core.dart';
import '../../maintainence/view/list/maintenance_list_screen.dart';
import '../widgets/admin_home_nav_bar.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  late final PageController _pageController;
  late final AppCubit _appCubit;

  @override
  void initState() {
    super.initState();

    _appCubit = context.read<AppCubit>();

    _pageController = PageController(
      initialPage: _appCubit.state.adminDashIndex,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onIndexChanged(int newIndex) {
    final currentIndex = _appCubit.state.adminDashIndex;

    _appCubit.setAdminDashIndex(newIndex);

    if ((newIndex - currentIndex).abs() == 1) {
      _pageController.animateToPage(
        newIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _pageController.jumpToPage(newIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = context.select<AppCubit, int>(
      (cubit) => cubit.state.adminDashIndex,
    );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        if (currentIndex != 0) {
          _onIndexChanged(0);
        } else {
          return CustomDialog.confirmationDialog(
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
        }
      },
      child: ColoredBox(
        color: context.onPrimary,
        child: SafeArea(
          child: Scaffold(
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
                SettingsScreen(isFromResident: false),
              ],
            ),
            bottomNavigationBar: SafeArea(
              child: AdminHomeNavigationBar(
                selectedIndex: currentIndex,
                onDestinationChange: _onIndexChanged,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
