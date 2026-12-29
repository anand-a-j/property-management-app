import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/module/resident/home/controller/bloc/resident_details_bloc.dart';
import 'package:naseem/routes/router_path.dart';

class WaitingApprovalScreen extends StatelessWidget {
  const WaitingApprovalScreen({super.key});

  void _refreshAndGoHome(BuildContext context) {
    final residentId = authentication.profile?.id ?? '';
    if (residentId.isNotEmpty) {
      context.read<ResidentDetailsBloc>().add(
        FetchResidentDetails(residentId: residentId),
      );
    }
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(RouterPath.residentHome);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Onboarding Status',
        leadingOnTap: () => _refreshAndGoHome(context),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppConsts.pExtraLarge),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: context.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.hourglass_top_rounded,
                    size: 38,
                    color: context.primary,
                  ),
                ),
                const SizedBox(height: AppConsts.pLarge),
                Text(
                  'Waiting for Manager Approval',
                  textAlign: TextAlign.center,
                  style: context.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppConsts.pSmall),
                Text(
                  'Thank you for completing your onboarding details. Your property manager is reviewing your documents and lease submission. You will be able to schedule your move-in once approved.',
                  textAlign: TextAlign.center,
                  style: context.bodyMedium?.copyWith(
                    color: context.secondaryContainer,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: AppConsts.pExtraLarge),
                CustomButton(
                  label: 'Back to Home',
                  onPressed: () => _refreshAndGoHome(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
