import 'package:naseem/module/admin/lease/model/lease_move_out.dart';

/// Represents a security deposit return entry on the Payments side,
/// backed by a [LeaseMoveOut] record with joined lease/unit/resident labels.
class DepositReturnRecord {
  const DepositReturnRecord({
    required this.moveOut,
    required this.leaseNumber,
    required this.unitName,
    required this.communityName,
    required this.residentName,
  });

  final LeaseMoveOut moveOut;
  final String leaseNumber;
  final String unitName;
  final String communityName;
  final String residentName;

  factory DepositReturnRecord.fromJson(Map<String, dynamic> json) {
    final leaseMap = json['lease'] as Map?;
    final unitMap = json['unit'] as Map?;
    final communityMap = unitMap?['community'] as Map?;
    final residentMap = json['resident'] as Map?;

    return DepositReturnRecord(
      moveOut: LeaseMoveOut.fromJson(json),
      leaseNumber: leaseMap?['lease_number']?.toString() ?? '-',
      unitName: unitMap?['name']?.toString() ?? '-',
      communityName: communityMap?['name']?.toString() ?? '-',
      residentName: residentMap?['name']?.toString() ?? '-',
    );
  }
}
