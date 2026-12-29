import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naseem/core/bloc/cubit/app_cubit.dart';
import 'package:naseem/core/utils/bloc_observer.dart';

import 'package:naseem/core/utils/snackbar_manager.dart';

import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:naseem/module/admin/community/controller/bloc/bloc/community_listing_bloc.dart';
import 'package:naseem/module/admin/community/controller/repo/community_repo.dart';
import 'package:naseem/module/admin/home/controller/repo/dashboard_stats_repo.dart';
import 'package:naseem/module/admin/lease/controller/blocs/bloc/active_lease_bloc.dart';
import 'package:naseem/module/admin/lease/controller/blocs/bloc/lease_bloc.dart';
import 'package:naseem/module/admin/lease/controller/blocs/bloc/lease_list_bloc.dart';
import 'package:naseem/module/admin/lease/controller/blocs/bloc/lease_movement_bloc.dart';
import 'package:naseem/module/admin/lease/controller/blocs/move_out/lease_move_out_bloc.dart';
import 'package:naseem/module/admin/lease/controller/blocs/renewal/lease_renewal_bloc.dart';
import 'package:naseem/module/admin/lease/controller/repo/lease_move_out_repo.dart';
import 'package:naseem/module/admin/lease/controller/repo/lease_movement_repo.dart';
import 'package:naseem/module/admin/lease/controller/repo/lease_renewal_repo.dart';
import 'package:naseem/module/admin/lease/controller/repo/lease_repo.dart';
import 'package:naseem/module/admin/maintainence/controller/bloc/bloc/maintenance_list_bloc.dart';
import 'package:naseem/module/admin/payment/controller/bloc/bloc/payment_list_bloc.dart';
import 'package:naseem/module/admin/payment/controller/bloc/payment_bloc.dart';
import 'package:naseem/module/admin/payment/controller/repo/payment_repo.dart';
import 'package:naseem/module/admin/recent_activity/controller/bloc/recent_activity_bloc.dart';
import 'package:naseem/module/admin/recent_activity/controller/repo/recent_activity_repo.dart';
import 'package:naseem/module/admin/resident/controller/bloc/bloc/residient_list_bloc.dart';
import 'package:naseem/module/admin/unit/controller/bloc/bloc/unit_list_bloc.dart';
import 'package:naseem/module/admin/unit/controller/bloc/unit_bloc.dart';
import 'package:naseem/module/admin/unit/controller/repo/unit_repo.dart';
import 'package:naseem/module/admin/visitor/controller/bloc/bloc/visitor_list_bloc.dart';
import 'package:naseem/module/admin/visitor/controller/bloc/visitor_bloc.dart';
import 'package:naseem/module/admin/visitor/controller/repo/visitor_repo.dart';
import 'package:naseem/module/auth/core/controller/bloc/auth_bloc.dart';
import 'package:naseem/module/auth/core/controller/repo/auth_repo.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/module/auth/password/controller/bloc/change_password_bloc.dart';
import 'package:naseem/module/auth/profile/bloc/profile_bloc.dart';
import 'package:naseem/module/auth/profile/controller/profile_repo.dart';
import 'package:naseem/module/platform_admin/controller/bloc/manager_bloc.dart';
import 'package:naseem/module/platform_admin/controller/repo/manager_repo.dart';
import 'package:naseem/module/resident/home/controller/repo/resident_details_repo.dart';
import 'package:naseem/module/staff/controller/maintaince_staff/bloc/status/maintenance_status_bloc.dart';
import 'package:naseem/module/staff/controller/security/bloc/security_lease_movement_bloc.dart';
import 'package:naseem/module/staff/controller/security/repo/security_lease_movement_repo.dart';
import 'package:naseem/module/staff/controller/stafff_bloc/staff_bloc.dart';
import 'package:naseem/module/staff/controller/repo/staff_repo.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_constants.dart';
import 'core/service/hive_ce_service.dart';
import 'core/service/supabase_service.dart';
import 'core/theme/app_theme.dart';

import 'module/admin/home/controller/cubit/dashboard_stats_cubit.dart';
import 'module/admin/maintainence/controller/bloc/maintenance_bloc.dart';
import 'module/admin/maintainence/controller/repo/maintenance_repo.dart';
import 'module/admin/resident/controller/bloc/resident_bloc.dart';
import 'module/admin/resident/controller/repo/resident_repo.dart';
import 'module/resident/home/controller/bloc/resident_details_bloc.dart';
import 'module/resident/onboarding/controller/bloc/tenant_onboarding_bloc.dart';
import 'module/staff/controller/maintaince_staff/bloc/maintenance_staff_bloc.dart';
import 'module/staff/controller/maintaince_staff/repo/maintaince_staff_repo.dart';
import 'routes/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.init();

  await supabaseService.init();

  Bloc.observer = SimpleBlocObserver();
  runApp(
    MultiProvider(
      providers: [
        BlocProvider<AppCubit>(create: (context) => AppCubit()),
        BlocProvider<AuthBloc>(
          create: (context) => AuthBloc(authService: authentication),
        ),
        BlocProvider<ManagerBloc>(
          create: (context) => ManagerBloc(repo: ManagerRepo()),
        ),

        BlocProvider<CommunityListingBloc>(
          create: (context) =>
              CommunityListingBloc(communityRepo: CommunityRepo()),
        ),

        BlocProvider<UnitListBloc>(
          create: (context) => UnitListBloc(unitRepo: UnitRepo()),
        ),

        // Migrate the bloc later
        BlocProvider<ResidentBloc>(
          create: (context) => ResidentBloc(repo: ResidentRepo()),
        ),
        BlocProvider<UnitBloc>(
          create: (context) => UnitBloc(unitRepo: UnitRepo()),
        ),
        BlocProvider<StaffBloc>(
          create: (context) => StaffBloc(repo: StaffRepo()),
        ),
        BlocProvider<LeaseBloc>(
          create: (context) => LeaseBloc(leaseRepo: LeaseRepo()),
        ),
        BlocProvider<ActiveLeaseBloc>(
          create: (context) => ActiveLeaseBloc(leaseRepo: LeaseRepo()),
        ),
        BlocProvider<LeaseMovementBloc>(
          create: (context) =>
              LeaseMovementBloc(repository: LeaseMovementRepo()),
        ),
        BlocProvider<TenantOnboardingBloc>(
          create: (context) =>
              TenantOnboardingBloc(repository: LeaseMovementRepo()),
        ),
        BlocProvider<LeaseRenewalBloc>(
          create: (context) => LeaseRenewalBloc(repo: LeaseRenewalRepo()),
        ),
        BlocProvider<LeaseMoveOutBloc>(
          create: (context) => LeaseMoveOutBloc(repo: LeaseMoveOutRepo()),
        ),
        BlocProvider<PaymentBloc>(
          create: (context) => PaymentBloc(paymentRepo: PaymentRepo()),
        ),
        BlocProvider(
          create: (context) =>
              MaintenanceBloc(maintenanceRepo: MaintenanceRepo()),
        ),
        BlocProvider<VisitorBloc>(
          create: (context) => VisitorBloc(visitorRepo: VisitorRepo()),
        ),
        BlocProvider<DashboardStatsCubit>(
          create: (context) =>
              DashboardStatsCubit(dashboardStatsRepo: DashboardStatsRepo()),
        ),
        BlocProvider<ResidentDetailsBloc>(
          create: (context) => ResidentDetailsBloc(repo: ResidentDetailsRepo()),
        ),
        BlocProvider<SecurityLeaseMovementBloc>(
          create: (context) =>
              SecurityLeaseMovementBloc(repo: SecurityLeaseMovementRepo()),
        ),
        BlocProvider<MaintenanceStaffBloc>(
          create: (context) =>
              MaintenanceStaffBloc(repo: MaintainceStaffRepo()),
        ),
        BlocProvider<MaintenanceStatusBloc>(
          create: (context) =>
              MaintenanceStatusBloc(maintenanceRepo: MaintenanceRepo()),
        ),
        BlocProvider<VisitorListBloc>(
          create: (context) => VisitorListBloc(visitorRepo: VisitorRepo()),
        ),
        BlocProvider<PaymentListBloc>(
          create: (context) => PaymentListBloc(paymentRepo: PaymentRepo()),
        ),
        BlocProvider<LeaseListBloc>(
          create: (context) => LeaseListBloc(leaseRepo: LeaseRepo()),
        ),
        BlocProvider<MaintenanceListBloc>(
          create: (context) =>
              MaintenanceListBloc(maintenanceRepo: MaintenanceRepo()),
        ),
        BlocProvider<ResidentListBloc>(
          create: (context) => ResidentListBloc(repo: ResidentRepo()),
        ),
        BlocProvider<RecentActivityBloc>(
          create: (context) =>
              RecentActivityBloc(recentActivityRepo: RecentActivityRepo()),
        ),
        BlocProvider<ProfileBloc>(
          create: (context) => ProfileBloc(profileRepo: ProfileRepo()),
        ),
        BlocProvider<ChangePasswordBloc>(
          create: (context) => ChangePasswordBloc(authRepo: AuthRepo()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box>(
      valueListenable: settings.listenable(keys: [themeModeKey]),
      builder: (context, value, child) {
        // TODO: Light theme after version 1 release
        // final ThemeMode themeMode = ThemeMode.values[value.get(
        //   themeModeKey,
        //   defaultValue: 0,
        // )];

        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          //
          routerConfig: router,
          themeMode: ThemeMode.light,
          scaffoldMessengerKey: Snack.messengerKey,
          title: AppConsts.appName,
          theme: AppThemes.lightThemeData(context),
        );
      },
    );
  }
}
