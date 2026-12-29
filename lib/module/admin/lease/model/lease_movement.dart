import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enum/lease_movement_status.dart';
import '../../../../core/enum/lease_movement_type.dart';
import 'lease_co_occupant.dart';
import 'lease_vehicle.dart';

part 'lease_movement.freezed.dart';
part 'lease_movement.g.dart';

@freezed
abstract class LeaseMovement with _$LeaseMovement {
  @JsonSerializable(explicitToJson: true)
  const factory LeaseMovement({
    required String id,

    @JsonKey(name: 'lease_id') required String leaseId,

    @JsonKey(name: 'movement_type') required LeaseMovementType movementType,

    @Default(LeaseMovementStatus.notStarted) LeaseMovementStatus status,

    @JsonKey(name: 'requested_by') required String requestedBy,

    @JsonKey(name: 'requested_at') required DateTime requestedAt,

    @JsonKey(name: 'invited_at') DateTime? invitedAt,

    @JsonKey(name: 'onboarding_submitted_at') DateTime? onboardingSubmittedAt,

    @JsonKey(name: 'lease_reviewed_at') DateTime? leaseReviewedAt,

    @JsonKey(name: 'rules_accepted') @Default(false) bool rulesAccepted,

    @JsonKey(name: 'has_vehicle') @Default(false) bool hasVehicle,

    @JsonKey(name: 'access_cards_count') int? accessCardsCount,

    @JsonKey(name: 'preferred_move_in_at') DateTime? preferredMoveInAt,

    @JsonKey(name: 'move_in_details_submitted_at')
    DateTime? moveInDetailsSubmittedAt,

    @JsonKey(name: 'manager_reviewed_by') String? managerReviewedBy,

    @JsonKey(name: 'manager_reviewed_at') DateTime? managerReviewedAt,

    @JsonKey(name: 'manager_rejection_reason') String? managerRejectionReason,

    @JsonKey(name: 'security_reviewed_by') String? securityReviewedBy,

    @JsonKey(name: 'security_reviewed_at') DateTime? securityReviewedAt,

    @JsonKey(name: 'security_rejection_reason') String? securityRejectionReason,

    @JsonKey(name: 'move_in_final_approved_by') String? moveInFinalApprovedBy,

    @JsonKey(name: 'move_in_final_approved_at') DateTime? moveInFinalApprovedAt,

    @JsonKey(name: 'completed_at') DateTime? completedAt,

    @JsonKey(name: 'created_at') required DateTime createdAt,

    @JsonKey(name: 'updated_at') required DateTime updatedAt,

    @JsonKey(name: 'co_occupants')
    @Default([])
    List<LeaseCoOccupant> coOccupants,

    @Default([]) List<LeaseVehicle> vehicles,
  }) = _LeaseMovement;

  factory LeaseMovement.fromJson(Map<String, dynamic> json) =>
      _$LeaseMovementFromJson(json);
}
