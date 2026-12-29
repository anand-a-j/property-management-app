import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../core/api/data_response.dart';
import '../../../../../core/utils/error_log.dart';
import '../../../model/security_lease_movement.dart';

class SecurityLeaseMovementRepo {
  final SupabaseClient _client = Supabase.instance.client;

  Future<DataResponse<List<SecurityLeaseMovement>>>
  fetchSecurityLeaseMovements({required String orgId}) async {
    try {
      // Show approved move-outs and approved move-ins where tenant has
      // submitted vehicles / access cards / preferred move-in date & time.
      final data = await _client
          .from('security_lease_movements_view')
          .select()
          .eq('org_id', orgId)
          .eq('status', 'approved')
          .or('movement_type.eq.move_out,move_in_details_submitted_at.not.is.null')
          .order('preferred_move_in_at', ascending: true, nullsFirst: false)
          .order('requested_at', ascending: false)
          .limit(30);

      final movements = (data as List)
          .map(
            (e) => SecurityLeaseMovement.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList();

      return DataResponse(data: movements);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog(
          "SecurityLeaseMovementRepo.fetchSecurityLeaseMovements",
          e,
          stack,
        ),
      );
    }
  }
}
