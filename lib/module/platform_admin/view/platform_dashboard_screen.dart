import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:naseem/core/bloc/cubit/app_cubit.dart';
import 'package:naseem/core/enum/user_role.dart';
import 'package:naseem/core/widgets/drawer/app_drawer.dart';
import 'package:naseem/core/widgets/drawer/drawer_appbar.dart';
import 'package:naseem/module/auth/password/view/change_password_screen.dart';

import '../../../core/core.dart';
import '../../../core/enum/sign_up_type.dart';
import '../../../core/widgets/stats_card.dart';
import '../../../routes/router_path.dart';
import '../../auth/core/model/profile.dart';
import '../controller/bloc/manager_bloc.dart';
import '../model/manager_response.dart';
import 'widgets/manager_card.dart';

class PlatformDashboardScreen extends StatefulWidget {
  const PlatformDashboardScreen({super.key});

  @override
  State<PlatformDashboardScreen> createState() =>
      _PlatformDashboardScreenState();
}

class _PlatformDashboardScreenState extends State<PlatformDashboardScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<AppCubit>().resetDrawerForRole(UserRole.platformAdmin);
      context.read<ManagerBloc>().add(const FetchManagers());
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
        appCubit.selectDrawerItem(key: key, title: 'Platform Admin');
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
              child: BlocBuilder<ManagerBloc, ManagerState>(
                builder: (context, state) {
                  if (state is ManagerLoading) {
                    return const _DashboardLoading();
                  }

                  if (state is ManagerFailed) {
                    return _DashboardError(
                      message: state.error,
                      onRetry: () {
                        context.read<ManagerBloc>().add(const FetchManagers());
                      },
                    );
                  }

                  if (state is ManagerSuccess) {
                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _DashboardHeaderOverview(response: state.response),
                          const SizedBox(height: AppConsts.pSide),
                          _ManagerListSection(
                            managers: state.response.managers,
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
        floatingActionButton: isDashboard
            ? FloatingAddButton(
                title: 'Add Manager',
                onTap: () {
                  context.push(
                    RouterPath.signUp,
                    extra: {'type': SignUpType.manager},
                  );
                },
              )
            : null,
      ),
    );
  }
}

class _DashboardHeaderOverview extends StatelessWidget {
  final ManagerResponse response;

  const _DashboardHeaderOverview({required this.response});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: context.secondary,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Manage property groups and platform overview',
            style: context.bodyMedium?.copyWith(
              color: context.secondaryContainer,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'Total Manager',
                  value: response.totalManagers.toString(),
                  icon: Icons.admin_panel_settings_outlined,
                  iconColor: context.primary,
                  borderColor: Colors.white24,
                  titleColor: context.onPrimary.withValues(alpha: 0.7),
                  valueColor: context.onPrimary,
                ),
              ),
              const SizedBox(width: AppConsts.pSmall),
              Expanded(
                child: StatCard(
                  title: 'Total Users',
                  value: response.activeUsers.toString(),
                  icon: Icons.people_outline_rounded,
                  iconColor: const Color(0xFF4DD0E1),
                  borderColor: Colors.white24,
                  titleColor: context.onPrimary.withValues(alpha: 0.7),
                  valueColor: context.onPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _ManagerListSection extends StatelessWidget {
  final List<Profile> managers;

  const _ManagerListSection({required this.managers});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConsts.pSide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Registered Managers',
            style: context.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppConsts.pMedium),
          if (managers.isEmpty)
            const _EmptyManagers()
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: managers.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(height: AppConsts.pSmall),
              itemBuilder: (context, index) {
                final manager = managers[index];

                return ManagerCard(
                  index: index,
                  manager: manager,
                  isActive: manager.deletedAt == null,
                );
              },
            ),
          const SizedBox(height: AppConsts.pExtraLarge),
        ],
      ),
    );
  }
}

class _DashboardLoading extends StatelessWidget {
  const _DashboardLoading();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConsts.pSide),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: AppConsts.pMedium),
            Text('Loading dashboard...', style: context.bodyMedium),
            const SizedBox(height: AppConsts.pSmall),
            Text(
              'Please wait while we fetch the latest manager details.',
              textAlign: TextAlign.center,
              style: context.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardError extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _DashboardError({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConsts.pSide),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: 48,
              color: context.colorScheme.error,
            ),
            const SizedBox(height: AppConsts.pMedium),
            Text(
              'Unable to load dashboard',
              textAlign: TextAlign.center,
              style: context.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppConsts.pSmall),
            Text(
              'We couldn’t load the manager details right now. '
              'Please try again.',
              textAlign: TextAlign.center,
              style: context.bodyMedium,
            ),
            const SizedBox(height: AppConsts.pSmall),
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.bodySmall,
            ),
            const SizedBox(height: AppConsts.pMedium),
            ElevatedButton(onPressed: onRetry, child: const Text('Try Again')),
          ],
        ),
      ),
    );
  }
}

class _EmptyManagers extends StatelessWidget {
  const _EmptyManagers();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConsts.pExtraLarge),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.people_outline_rounded,
              size: 48,
              color: context.colorScheme.outline,
            ),
            const SizedBox(height: AppConsts.pMedium),
            Text(
              'No managers yet',
              style: context.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppConsts.pSmall),
            Text(
              'Add a manager to get started.',
              textAlign: TextAlign.center,
              style: context.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
