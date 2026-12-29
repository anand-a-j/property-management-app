import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/enum/user_role.dart' show UserRole;
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';

import '../../../module/auth/core/controller/bloc/auth_bloc.dart';
import '../../../module/auth/core/controller/bloc/auth_event.dart';
import '../../../module/auth/core/controller/bloc/auth_state.dart';
import '../../../routes/router_path.dart';
import '../../bloc/cubit/app_cubit.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.onSelect});

  final ValueChanged<String> onSelect;

  UserRole? get role => authentication.profile?.role;

  List<_DrawerItem> get menuItems {
    return switch (role) {
      UserRole.manager => const [
        _DrawerItem('Dashboard', Icons.home_outlined, 'home'),
        _DrawerItem('Community', Icons.apartment_outlined, 'community'),
        _DrawerItem('Residents', Icons.people_outline, 'residents'),
        _DrawerItem('Payments', Icons.payment_outlined, 'payments'),
        _DrawerItem('Maintenance', Icons.handyman_outlined, 'maintenance'),
        _DrawerItem('Staffs', Icons.badge_outlined, 'staffs'),
        _DrawerItem('Visitors', Icons.manage_accounts_outlined, 'visitors'),
        _DrawerItem('Manage Lease', Icons.assignment_outlined, 'leases'),
      ],

      UserRole.resident => const [
        _DrawerItem('Home', Icons.home_outlined, 'home'),
        _DrawerItem('Visitors', Icons.people_outline, 'visitors'),
        _DrawerItem('Payments', Icons.payment_outlined, 'payments'),
        _DrawerItem('Maintenance', Icons.handyman_outlined, 'maintenance'),
      ],

      UserRole.security => const [
        _DrawerItem('Security', Icons.shield_outlined, 'home'),
      ],

      UserRole.maintenance => const [
        _DrawerItem('Maintenance', Icons.handyman_outlined, 'home'),
      ],

      UserRole.platformAdmin => const [
        _DrawerItem(
          'Platform Admin',
          Icons.admin_panel_settings_outlined,
          'home',
        ),
      ],

      null => const [],
    };
  }

  String get roleLabel {
    return switch (role) {
      UserRole.platformAdmin => 'Platform Admin',
      UserRole.manager => 'Property Manager',
      UserRole.resident => 'Resident',
      UserRole.security => 'Security Staff',
      UserRole.maintenance => 'Maintenance Staff',
      null => '',
    };
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLogoutSuccess) {
          context.read<AppCubit>().resetAll();
          context.go(RouterPath.welcome);
        }
      },
      child: Drawer(
        backgroundColor: context.onPrimary,
        child: SafeArea(
          child: BlocBuilder<AppCubit, AppState>(
            buildWhen: (prev, curr) =>
                prev.selectedDrawerKey != curr.selectedDrawerKey,
            builder: (context, appState) {
              return Column(
                children: [
                  // Profile section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CircleAvatar(
                          radius: 28,
                          child: Icon(Icons.person_outline, size: 30),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          authentication.profile?.name ?? '',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          roleLabel,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),

                  Divider(color: context.secondary.withValues(alpha: 0.25)),

                  // Navigation
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        ...menuItems.map(
                          (item) => _buildTile(
                            context,
                            item,
                            selected: appState.selectedDrawerKey == item.key,
                          ),
                        ),

                        Divider(
                          color: context.secondary.withValues(alpha: 0.25),
                        ),
                        _buildSectionTitle(context, 'Account'),

                        _buildTile(
                          context,
                          const _DrawerItem(
                            'Change Password',
                            Icons.lock_outline,
                            'change_password',
                          ),
                          selected:
                              appState.selectedDrawerKey == 'change_password',
                        ),
                      ],
                    ),
                  ),

                  Divider(color: context.secondary.withValues(alpha: 0.25)),

                  // Logout
                  ListTile(
                    leading: Icon(
                      Icons.logout,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    title: Text(
                      'Logout',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    onTap: () => _confirmLogout(context),
                  ),

                  const SizedBox(height: 8),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildTile(
    BuildContext context,
    _DrawerItem item, {
    required bool selected,
  }) {
    return ListTile(
      selected: selected,
      selectedTileColor: context.primary.withValues(alpha: 0.08),
      selectedColor: context.primary,
      leading: Icon(item.icon),
      title: Text(
        item.title,
        style: TextStyle(
          fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        onSelect(item.key);
      },
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: Theme.of(context).colorScheme.secondary,
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    CustomDialog.confirmationDialog(
      context: context,
      title: 'Sign Out',
      subTitle: 'Are you sure you want to sign out?',
      cancelTitle: 'Cancel',
      sumbitTitle: 'Sign Out',
      cancelOnTap: () {
        Navigator.pop(context);
      },
      sumbitOnTap: () {
        Navigator.pop(context);
        context.read<AppCubit>().resetAll();
        context.read<AuthBloc>().add(const AuthSignOut());
      },
    );
  }
}

class _DrawerItem {
  const _DrawerItem(this.title, this.icon, this.key);

  final String title;
  final IconData icon;
  final String key;
}
