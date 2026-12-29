import '../../module/admin/lease/model/lease.dart';

class LeaseRenewalArgs {
  final Lease lease;
  final String unitName;
  final String communityName;

  const LeaseRenewalArgs({
    required this.lease,
    required this.unitName,
    required this.communityName,
  });
}
