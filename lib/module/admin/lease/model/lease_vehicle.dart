import 'package:freezed_annotation/freezed_annotation.dart';

part 'lease_vehicle.freezed.dart';
part 'lease_vehicle.g.dart';

@freezed
abstract class LeaseVehicle with _$LeaseVehicle {
  const factory LeaseVehicle({
    String? id,
    @JsonKey(name: 'lease_id') String? leaseId,
    @JsonKey(name: 'movement_id') String? movementId,
    @JsonKey(name: 'vehicle_type') required String vehicleType,
    @JsonKey(name: 'registration_number') required String registrationNumber,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _LeaseVehicle;

  factory LeaseVehicle.fromJson(Map<String, dynamic> json) =>
      _$LeaseVehicleFromJson(json);
}
