import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:naseem/module/admin/community/controller/repo/community_repo.dart';
import 'package:naseem/module/admin/community/view/add_community_screen.dart';

import 'package:naseem/module/admin/unit/view/add_unit/add_unit_screen.dart';
import 'package:naseem/module/admin/unit/view/unit_details/unit_details_screen.dart';
import 'package:naseem/module/auth/core/controller/repo/auth_repo.dart';
import 'package:naseem/module/auth/password/controller/bloc/change_password_bloc.dart';
import 'package:naseem/module/doc_management/controller/cubit/document_cubit.dart';
import 'package:naseem/module/doc_management/controller/document_repo.dart';
import 'package:naseem/module/platform_admin/view/platform_dashboard_screen.dart';
import 'package:naseem/module/staff/view/staff_list/staff_list_screen.dart';
import 'package:naseem/routes/args/resident_lease_details_args.dart';

import 'package:naseem/routes/router_path.dart';

import 'package:hive_ce/hive.dart';

import '../core/enum/box_types.dart';

import '../core/enum/sign_up_type.dart';
import '../module/admin/community/controller/bloc/community_bloc.dart';
import '../module/admin/home/view/admin_home_screen.dart';
import '../module/admin/lease/view/add/add_lease_screen.dart';
import '../module/admin/lease/view/details/lease_details_screen.dart';
import '../module/admin/lease/view/list/lease_list_screen.dart';
import '../module/admin/lease/view/move_out/lease_move_out_screen.dart';
import '../module/admin/lease/view/renewal/lease_renewal_screen.dart';
import '../module/admin/maintainence/view/add/add_maintainence_screen.dart';
import '../module/admin/maintainence/view/list/maintenance_list_screen.dart';
import '../module/admin/payment/view/screen/add/payment_add_screen.dart';
import '../module/admin/resident/view/resident_details_screen.dart';
import '../module/admin/resident/view/resident_list_screen.dart';
import '../module/admin/unit/view/unit_list/unit_list_screen.dart';
import '../module/admin/visitor/view/add/add_visitor_screen.dart';
import '../module/admin/visitor/view/list/visitor_list_screen.dart';
import '../module/auth/password/view/change_password_screen.dart';
import '../module/auth/profile/bloc/profile_bloc.dart';
import '../module/auth/profile/controller/profile_repo.dart';
import '../module/auth/profile/view/edit_profile_screen.dart';
import '../module/auth/sign_in/view/screen/sign_in_screen.dart';
import '../module/auth/sign_up/view/screen/sign_up_screen.dart';
import '../module/auth/splash/splash_screen.dart';
import '../module/auth/welcome/welcome_screen.dart';
import '../module/resident/home/view/resident_home_screen.dart';
import '../module/resident/lease_details/resident_lease_details_screen.dart';
import '../module/resident/onboarding/screen/move_in_details_screen.dart';
import '../module/resident/onboarding/screen/tenant_onboarding_screen.dart';
import '../module/resident/onboarding/screen/waiting_approval_screen.dart';
import '../module/resident/renewal/screen/tenant_renewal_screen.dart';
import '../module/staff/view/maintaince_staff/staff_maintenance_dashboard_screen.dart';
import '../module/staff/view/security/security_dashboard_screen.dart';
import 'args/add_community_args.dart';
import 'args/add_lease_args.dart';
import 'args/add_maintenance_args.dart';
import 'args/add_payment_args.dart';
import 'args/add_unit_args.dart';
import 'args/add_visitor_args.dart';
import 'args/edit_profile_args.dart';
import 'args/lease_details_args.dart';
import 'args/lease_move_out_args.dart';
import 'args/lease_renewal_args.dart';
import 'args/maintenance_list_args.dart';
import 'args/resident_details_args.dart';
import 'args/tenant_onboarding_args.dart';
import 'args/unit_details_args.dart';
import 'args/unit_list_args.dart';
import 'args/visitor_list_args.dart';
import 'page_transition.dart';

final Box<dynamic> settings = Hive.box(BoxType.settings.name);

final GoRouter router = GoRouter(
  initialLocation: "/",

  debugLogDiagnostics: true,
  observers: [HeroController()],
  redirect: (BuildContext context, GoRouterState state) {
    // final bool onboardingCompleted =
    //     settings.get(onboardingCompleteKey, defaultValue: false);

    // final bool isOnboardingRoute = state.matchedLocation == '/onboarding';

    // // If onboarding NOT completed → force onboarding
    // if (!onboardingCompleted && !isOnboardingRoute) {
    //   return '/onboarding';
    // }

    // // If onboarding completed → skip onboarding
    // if (onboardingCompleted && isOnboardingRoute) {
    //   return '/dashboard';
    // }

    return null; // no redirect
  },
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      name: 'splash-screen',
      builder: (BuildContext context, GoRouterState state) {
        return const SplashScreen();
      },
    ),
    GoRoute(
      path: RouterPath.welcome,
      name: 'welcome-screen',
      pageBuilder: (context, state) {
        return PremiumPageTransition(page: const WelcomeScreen());
      },
    ),

    GoRoute(
      path: RouterPath.signIn,
      name: 'signin-screen',
      pageBuilder: (context, state) {
        return SlideTransitionPage(
          beginOffset: Offset(0, 1),
          page: const SignInScreen(),
        );
      },
    ),

    GoRoute(
      path: RouterPath.changePassword,
      name: 'change-password-screen',
      pageBuilder: (context, state) {
        return SlideTransitionPage(
          beginOffset: const Offset(0, 1),
          page: BlocProvider<ChangePasswordBloc>(
            create: (context) => ChangePasswordBloc(authRepo: AuthRepo()),
            child: const ChangePasswordScreen(),
          ),
        );
      },
    ),

    GoRoute(
      path: RouterPath.signUp,
      name: 'signup-screen',
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;

        final type = extra?['type'] as SignUpType? ?? SignUpType.resident;

        return SlideTransitionPage(
          beginOffset: Offset(0, -1),
          page: SignUpScreen(type: type),
        );
      },
    ),

    GoRoute(
      path: RouterPath.editProfile,
      name: 'edit-profile-screen',
      pageBuilder: (context, state) {
        final args = state.extra as EditProfileArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(0, 1),
          page: BlocProvider<ProfileBloc>(
            create: (context) => ProfileBloc(profileRepo: ProfileRepo()),
            child: EditProfileScreen(
              role: args.role,
              initialName: args.initialName,
              initialPhone: args.initialPhone,
              initialEmail: args.initialEmail,
              initialFirstName: args.initialFirstName,
              initialLastName: args.initialLastName,
              initialNickname: args.initialNickname,
              initialEmiratesId: args.initialEmiratesId,
              id: args.id,
            ),
          ),
        );
      },
    ),
    // Platform Admin-----------------------------------------------------------
    GoRoute(
      path: RouterPath.platformDashboard,
      name: 'platform-dashboard-screen',
      pageBuilder: (context, state) {
        return FadeTransitionPage(page: PlatformDashboardScreen());
      },
    ),
    // Admin--------------------------------------------------------------------
    GoRoute(
      path: RouterPath.adminHome,
      name: 'admin-home-screen',
      pageBuilder: (context, state) {
        return FadeTransitionPage(
          page: MultiBlocProvider(
            providers: [
              BlocProvider<CommunityBloc>(
                create: (context) =>
                    CommunityBloc(communityRepo: CommunityRepo()),
              ),
            ],
            child: AdminHomeScreen(),
          ),
        );
      },
    ),

    GoRoute(
      path: RouterPath.residentList,
      name: 'resident-list-screen',
      pageBuilder: (context, state) {
        final isSelectionMode = state.extra as bool? ?? false;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: ResidentListScreen(isSelectionMode: isSelectionMode),
        );
      },
    ),

    GoRoute(
      path: RouterPath.residentDetails,
      name: 'resident-details-screen',
      pageBuilder: (context, state) {
        final args = state.extra as ResidentDetailsArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: ResidentDetailsScreen(resident: args.resident),
        );
      },
    ),

    GoRoute(
      path: RouterPath.addCommunity,
      name: 'add-community-screen',
      pageBuilder: (context, state) {
        final args = state.extra as AddCommunityArgs?;

        return SlideTransitionPage(
          beginOffset: const Offset(0, 1),
          page: BlocProvider<CommunityBloc>(
            create: (context) => CommunityBloc(communityRepo: CommunityRepo()),
            child: AddCommunityScreen(
              isEdit: args?.isEdit ?? false,
              community: args?.community,
            ),
          ),
        );
      },
    ),
    GoRoute(
      path: RouterPath.addUnit,
      name: 'add-unit-screen',
      pageBuilder: (context, state) {
        final args = state.extra as AddUnitArgs;
        return SlideTransitionPage(
          beginOffset: Offset(0, 1),
          page: AddUnitScreen(
            community: args.community,
            isEdit: args.isEdit,
            unit: args.unit,
          ),
        );
      },
    ),

    GoRoute(
      path: RouterPath.unitList,
      name: 'unit-list-screen',
      pageBuilder: (context, state) {
        final args = state.extra as UnitListArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: UnitListScreen(community: args.community),
        );
      },
    ),

    GoRoute(
      path: RouterPath.unitDetails,
      name: 'unit-details-screen',
      pageBuilder: (context, state) {
        final args = state.extra as UnitDetailsArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: UnitDetailsScreen(unit: args.unit, community: args.community),
        );
      },
    ),

    GoRoute(
      path: RouterPath.leaseList,
      name: 'lease-list-screen',
      pageBuilder: (context, state) {
        final isSelectionMode = state.extra as bool? ?? false;
        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: LeaseListScreen(isSelectionMode: isSelectionMode),
        );
      },
    ),

    GoRoute(
      path: RouterPath.addLease,
      name: 'add-lease-screen',
      pageBuilder: (context, state) {
        final args = state.extra as AddLeaseArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: BlocProvider<DocumentCubit>(
            create: (context) => DocumentCubit(DocumentRepo()),
            child: AddLeaseScreen(
              unit: args.unit,
              lease: args.lease,
              isEdit: args.isEdit,
              community: args.community,
            ),
          ),
        );
      },
    ),

    GoRoute(
      path: RouterPath.leaseDetails,
      name: 'lease-details-screen',
      pageBuilder: (context, state) {
        final args = state.extra as LeaseDetailsArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: LeaseDetailsScreen(
            lease: args.lease,
            unit: args.unit,
            community: args.community,
            isFromResident: args.isFromResident,
          ),
        );
      },
    ),
    GoRoute(
      path: RouterPath.leaseRenewal,
      name: 'lease-renewal-screen',
      pageBuilder: (context, state) {
        final args = state.extra as LeaseRenewalArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: LeaseRenewalScreen(
            lease: args.lease,
            unitName: args.unitName,
            communityName: args.communityName,
          ),
        );
      },
    ),
    GoRoute(
      path: RouterPath.leaseMoveOut,
      name: 'lease-move-out-screen',
      pageBuilder: (context, state) {
        final args = state.extra as LeaseMoveOutArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: LeaseMoveOutScreen(
            lease: args.lease,
            unitName: args.unitName,
            communityName: args.communityName,
          ),
        );
      },
    ),

    GoRoute(
      path: RouterPath.addPayment,
      name: 'add-payment-screen',
      pageBuilder: (context, state) {
        final args = state.extra as AddPaymentArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: AddPaymentScreen(
            lease: args.lease,
            community: args.community,
            unit: args.unit,
            isEdit: args.isEdit,
            payment: args.payment,
          ),
        );
      },
    ),

    GoRoute(
      path: RouterPath.maintenanceList,
      name: 'maintenance-list-screen',
      pageBuilder: (context, state) {
        final args = state.extra as MaintenanceListArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: MaintenanceListScreen(
            unitId: args.unitId,
            isFromResident: args.isFromResident,
          ),
        );
      },
    ),

    GoRoute(
      path: RouterPath.addMaintenance,
      name: 'add-maintenance-screen',
      pageBuilder: (context, state) {
        final args = state.extra as AddMaintenanceArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: AddMaintenanceScreen(
            unit: args.unit,
            community: args.community,
            isEdit: args.isEdit,
            maintenance: args.maintenance,
          ),
        );
      },
    ),

    GoRoute(
      path: RouterPath.visitorList,
      name: 'visitor-list-screen',
      pageBuilder: (context, state) {
        final args = state.extra as VisitorListArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: VisitorListScreen(unitId: args.unitId),
        );
      },
    ),

    GoRoute(
      path: RouterPath.addVisitor,
      name: 'add-visitor-screen',
      pageBuilder: (context, state) {
        final args = state.extra as AddVisitorArgs;
        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: AddVisitorScreen(
            isResident: args.isResident,
            leaseId: args.leaseId,
            residentId: args.residentId,
            unitId: args.unitId,
            isEdit: args.isEdit,
            visitor: args.visitor,
          ),
        );
      },
    ),

    GoRoute(
      path: RouterPath.staffList,
      name: 'staff-list-screen',
      pageBuilder: (context, state) {
        final isSelectionMode = state.extra as bool? ?? false;
        return SlideTransitionPage(
          beginOffset: Offset(1, 0),
          page: StaffListScreen(isSelectionMode: isSelectionMode),
        );
      },
    ),

    // Resident
    GoRoute(
      path: RouterPath.residentHome,
      name: 'resident-home-screen',
      pageBuilder: (context, state) {
        return SlideTransitionPage(
          beginOffset: Offset(1, 0),
          page: ResidentHomeScreen(),
        );
      },
    ),
    GoRoute(
      path: RouterPath.residentLeaseDetails,
      name: 'resident-lease-details-screen',
      pageBuilder: (context, state) {
        final args = state.extra as ResidentLeaseDetailsArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: ResidentLeaseDetailsScreen(leaseDetails: args.leaseDetails),
        );
      },
    ),
    GoRoute(
      path: RouterPath.tenantOnboarding,
      name: 'tenant-onboarding-screen',
      pageBuilder: (context, state) {
        final args = state.extra as TenantOnboardingArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: TenantOnboardingScreen(
            leaseId: args.leaseId,
            movementId: args.movementId,
            isReadOnly: args.isReadOnly,
          ),
        );
      },
    ),
    GoRoute(
      path: RouterPath.waitingApproval,
      name: 'waiting-approval-screen',
      pageBuilder: (context, state) {
        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: const WaitingApprovalScreen(),
        );
      },
    ),
    GoRoute(
      path: RouterPath.moveInDetails,
      name: 'move-in-details-screen',
      pageBuilder: (context, state) {
        final args = state.extra as TenantOnboardingArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: MoveInDetailsScreen(
            leaseId: args.leaseId,
            movementId: args.movementId ?? '',
          ),
        );
      },
    ),
    GoRoute(
      path: RouterPath.tenantRenewal,
      name: 'tenant-renewal-screen',
      pageBuilder: (context, state) {
        final args = state.extra as ResidentLeaseDetailsArgs;

        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: TenantRenewalScreen(leaseDetails: args.leaseDetails),
        );
      },
    ),
    GoRoute(
      path: RouterPath.securityHome,
      name: 'security-home-screen',
      pageBuilder: (context, state) {
        return SlideTransitionPage(
          beginOffset: Offset(1, 0),
          page: const SecurityDashboardScreen(),
        );
      },
    ),

    GoRoute(
      path: RouterPath.maintenanceStaffHome,
      name: 'maintenance-staff-home-screen',
      pageBuilder: (context, state) {
        return SlideTransitionPage(
          beginOffset: const Offset(1, 0),
          page: StaffMaintenanceDashboardScreen(),
        );
      },
    ),
  ],
);
