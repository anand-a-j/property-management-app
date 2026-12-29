import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enum/lease_move_out_status.dart';
import '../../../../core/enum/lease_movement_status.dart';
import '../../../../core/enum/lease_renewal_status.dart';
import '../../../../core/enum/lease_status.dart';
import '../../../../core/enum/resident_status.dart';
import '../../../../core/utils/lease_lifecycle_helper.dart';
import '../../../auth/core/model/profile.dart';
import '../../../auth/core/model/profile_details.dart';

part 'resident_list_response.freezed.dart';
part 'resident_list_response.g.dart';

@freezed
abstract class ResidentListResponse with _$ResidentListResponse {
  const factory ResidentListResponse({
    @JsonKey(name: 'resident_name') required String residentName,

    required Profile profile,

    @JsonKey(name: 'profile_details') ProfileDetails? profileDetails,

    @JsonKey(name: 'resident_status') required ResidentStatus residentStatus,

    @JsonKey(name: 'latest_lease_id') String? latestLeaseId,

    @JsonKey(name: 'latest_lease_status') LeaseStatus? latestLeaseStatus,

    @JsonKey(name: 'latest_move_in_id') String? latestMoveInId,

    @JsonKey(name: 'latest_move_in_status')
    LeaseMovementStatus? latestMoveInStatus,

    @JsonKey(name: 'current_lease_id') String? currentLeaseId,

    @JsonKey(name: 'current_lease_end_date') DateTime? currentLeaseEndDate,

    @JsonKey(name: 'days_to_expiry') int? daysToExpiry,

    @JsonKey(name: 'current_unit_id') String? currentUnitId,

    @JsonKey(name: 'current_unit_name') String? currentUnitName,

    @JsonKey(name: 'community_id') String? communityId,

    @JsonKey(name: 'community_name') String? communityName,

    @JsonKey(name: 'active_renewal_id') String? activeRenewalId,

    @JsonKey(name: 'active_renewal_status')
    LeaseRenewalStatus? activeRenewalStatus,

    @JsonKey(name: 'active_move_out_id') String? activeMoveOutId,

    @JsonKey(name: 'active_move_out_status')
    LeaseMoveOutStatus? activeMoveOutStatus,
  }) = _ResidentListResponse;

  factory ResidentListResponse.fromJson(Map<String, dynamic> json) =>
      _$ResidentListResponseFromJson(json);
}

extension ResidentListResponseX on ResidentListResponse {
  /// True when the tenant has completed onboarding and is awaiting manager verification.
  bool get isOnboardingReadyForReview =>
      latestMoveInStatus == LeaseMovementStatus.submitted;

  /// True when an active resident's lease expires within 130 days (red warning on Resident Card).
  bool get hasExpiryWarning =>
      residentStatus == ResidentStatus.current &&
      currentLeaseEndDate != null &&
      LeaseLifecycleHelper.isWithinRenewalWindow(currentLeaseEndDate!) &&
      activeRenewalStatus != LeaseRenewalStatus.completed;

  bool get isUnderRenewal => activeRenewalStatus?.isInProgress ?? false;

  bool get isRenewalOverdue =>
      activeRenewalStatus == LeaseRenewalStatus.responseOverdue;

  bool get hasActiveMoveOut =>
      activeMoveOutStatus != null &&
      activeMoveOutStatus != LeaseMoveOutStatus.completed &&
      activeMoveOutStatus != LeaseMoveOutStatus.cancelled;
}
