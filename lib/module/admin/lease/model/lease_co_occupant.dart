import 'package:freezed_annotation/freezed_annotation.dart';

part 'lease_co_occupant.freezed.dart';
part 'lease_co_occupant.g.dart';

@freezed
abstract class LeaseCoOccupant with _$LeaseCoOccupant {
  static const List<String> relationshipOptions = [
    'Spouse',
    'Child',
    'Parent',
    'Sibling',
    'Friend',
    'Relative',
    'Other',
  ];

  const factory LeaseCoOccupant({
    String? id,
    @JsonKey(name: 'lease_id') String? leaseId,
    @JsonKey(name: 'movement_id') String? movementId,
    required String name,
    String? relationship,
    String? phone,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _LeaseCoOccupant;

  factory LeaseCoOccupant.fromJson(Map<String, dynamic> json) =>
      _$LeaseCoOccupantFromJson(json);
}
