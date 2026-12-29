import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:naseem/core/enum/lease_move_out_status.dart';
import 'package:naseem/core/enum/lease_renewal_status.dart';
import 'package:naseem/core/utils/lease_lifecycle_helper.dart';
import 'package:naseem/core/widgets/status_tag.dart';
import 'package:naseem/module/admin/resident/model/resident_list_response.dart';

import '../../../../../core/core.dart';
import '../../../../../core/enum/resident_status.dart';

class ResidentCard extends StatelessWidget {
  final ResidentListResponse resident;
  final int index;

  const ResidentCard({super.key, required this.resident, required this.index});

  @override
  Widget build(BuildContext context) {
    final firstName = resident.profileDetails?.firstName.trim() ?? '';
    final lastName = resident.profileDetails?.lastName.trim() ?? '';

    final residentDisplayName = (firstName.isEmpty && lastName.isEmpty)
        ? resident.residentName
        : '$firstName $lastName'.trim();

    final hasExpiryWarning = resident.hasExpiryWarning;

    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(top: AppConsts.pMedium),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: hasExpiryWarning
              ? context.error.withValues(alpha: 0.5)
              : context.surface,
          width: 1.0,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: AppColorScheme.backgroundColor(index),
            child: Center(
              child: Icon(
                Icons.person_2_outlined,
                color: AppColorScheme.iconColor(index),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        residentDisplayName,
                        style: context.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    StatusTag(
                      status: resident.residentStatus.label,
                      color: resident.residentStatus.color,
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  resident.profile.phone ?? '',
                  style: context.bodyMedium?.copyWith(
                    color: context.secondary.withValues(alpha: 0.75),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  resident.profile.email,
                  style: context.bodyMedium?.copyWith(
                    color: context.secondary.withValues(alpha: 0.75),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  resident.residentStatus == ResidentStatus.invited
                      ? 'Invited · Pending onboarding'
                      : resident.residentStatus == ResidentStatus.onboarding
                      ? (resident.isOnboardingReadyForReview
                            ? 'Onboarding submitted · Ready for review'
                            : 'Onboarding in progress')
                      : resident.residentStatus == ResidentStatus.exited
                      ? 'Former resident'
                      : '${resident.communityName ?? ''} · ${resident.currentUnitName ?? ''}',
                  style: context.bodyMedium?.copyWith(
                    color: resident.isOnboardingReadyForReview
                        ? context.primary
                        : context.secondary.withValues(alpha: 0.5),
                    fontWeight: resident.isOnboardingReadyForReview
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
                ),

                // Red lease expiry warning (130-day renewal initiation window)
                if (hasExpiryWarning &&
                    resident.currentLeaseEndDate != null) ...[
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.warning_amber_rounded,
                        size: 15,
                        color: context.error,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${LeaseLifecycleHelper.expiryWarningText(resident.currentLeaseEndDate!)} · ${DateFormat('d MMM yyyy').format(resident.currentLeaseEndDate!)}',
                          style: context.bodySmall?.copyWith(
                            color: context.error,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],

                // Renewal / Move-Out workflow badge (separate from core lease status)
                if (resident.isUnderRenewal || resident.hasActiveMoveOut) ...[
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      if (resident.isUnderRenewal &&
                          resident.activeRenewalStatus != null)
                        StatusTag(
                          status: resident.activeRenewalStatus!.label,
                          color: resident.activeRenewalStatus!.color,
                        ),
                      if (resident.hasActiveMoveOut &&
                          resident.activeMoveOutStatus != null)
                        StatusTag(
                          status: resident.activeMoveOutStatus!.label,
                          color: resident.activeMoveOutStatus!.color,
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
