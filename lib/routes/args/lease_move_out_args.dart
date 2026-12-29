import '../../module/admin/lease/model/lease.dart';

class LeaseMoveOutArgs {
  final Lease lease;
  final String unitName;
  final String communityName;

  const LeaseMoveOutArgs({
    required this.lease,
    required this.unitName,
    required this.communityName,
  });
}
