import 'dart:developer';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../core/api/data_response.dart';
import '../../../../../core/enum/lease_move_out_status.dart';
import '../../../../../core/utils/error_log.dart';
import '../../../../../core/utils/lease_lifecycle_helper.dart';
import '../../../payment/model/deposit_return_record.dart';
import '../../model/lease_lifecycle_log.dart';
import '../../model/lease_move_out.dart';

class LeaseMoveOutRepo {
  final SupabaseClient _client = Supabase.instance.client;

  Future<DataResponse<LeaseMoveOut?>> getMoveOutForLease({
    required String leaseId,
  }) async {
    try {
      final data = await _client
          .from('lease_move_outs')
          .select()
          .eq('lease_id', leaseId)
          .neq('status', 'cancelled')
          .order('created_at', ascending: false)
          .limit(1)
          .maybeSingle();

      if (data == null) {
        return DataResponse(data: null);
      }

      return DataResponse(
        data: LeaseMoveOut.fromJson(Map<String, dynamic>.from(data)),
      );
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMoveOutRepo.getMoveOutForLease', e, stack),
      );
    }
  }

  Future<DataResponse<List<LeaseLifecycleLog>>> getLifecycleLogs({
    required String leaseId,
  }) async {
    try {
      final data = await _client
          .from('lease_lifecycle_logs')
          .select()
          .eq('lease_id', leaseId)
          .order('created_at', ascending: false)
          .limit(30);

      final logs = (data as List)
          .map(
            (e) =>
                LeaseLifecycleLog.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList();

      return DataResponse(data: logs);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMoveOutRepo.getLifecycleLogs', e, stack),
      );
    }
  }

  Future<DataResponse<LeaseMoveOut>> initiateMoveOut({
    required String leaseId,
    required String actorId,
    String? reason,
  }) async {
    try {
      final moveOutId = await _client.rpc(
        'initiate_move_out_directly',
        params: {
          'p_lease_id': leaseId,
          'p_actor_id': actorId,
          'p_reason': reason,
        },
      );

      final row = await _client
          .from('lease_move_outs')
          .select()
          .eq('id', moveOutId.toString())
          .single();

      try {
        await _client.functions.invoke(
          'send-tenant-email',
          body: {'type': 'move_out_initiated', 'lease_id': leaseId},
        );
      } catch (e) {
        log('LeaseMoveOutRepo.initiateMoveOut email skipped: $e');
      }

      return DataResponse(
        data: LeaseMoveOut.fromJson(Map<String, dynamic>.from(row)),
      );
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMoveOutRepo.initiateMoveOut', e, stack),
      );
    }
  }

  Future<DataResponse<List<DepositReturnRecord>>> getDepositReturns({
    required String orgId,
    String? leaseId,
    String? residentId,
  }) async {
    try {
      var query = _client
          .from('lease_move_outs')
          .select('''
            *,
            lease:leases!lease_move_outs_lease_id_fkey(lease_number, status),
            unit:units!lease_move_outs_unit_id_fkey(
              name,
              community:communities!units_community_id_fkey(name)
            ),
            resident:profiles!lease_move_outs_resident_id_fkey(name)
          ''')
          .eq('org_id', orgId)
          .neq('status', 'cancelled')
          .gt('security_deposit_amount', 0);

      if (leaseId != null && leaseId.isNotEmpty) {
        query = query.eq('lease_id', leaseId);
      }
      if (residentId != null && residentId.isNotEmpty) {
        query = query.eq('resident_id', residentId);
      }

      final data = await query.order('updated_at', ascending: false);

      final records = (data as List)
          .map(
            (e) => DepositReturnRecord.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList();

      return DataResponse(data: records);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMoveOutRepo.getDepositReturns', e, stack),
      );
    }
  }

  Future<DataResponse<LeaseMoveOut>> saveInspection({
    required String moveOutId,
    required String leaseId,
    required String orgId,
    required String managerId,
    required DateTime inspectionDate,
    required String inspectorName,
    required bool damageFound,
    String? damageDescription,
    required bool allKeysAndAccessItemsReturned,
    String? inspectionReportPath,
    required List<String> inspectionPhotoPaths,
    bool markCompleted = true,
  }) async {
    try {
      final now = DateTime.now().toUtc().toIso8601String();
      final cleanDamageDesc =
          damageFound && (damageDescription?.trim().isNotEmpty ?? false)
          ? damageDescription!.trim()
          : null;

      final updates = <String, dynamic>{
        'inspection_date': inspectionDate.toUtc().toIso8601String(),
        'inspector_name': inspectorName,
        'damage_found': damageFound,
        'damage_description': cleanDamageDesc,
        'all_keys_and_access_items_returned': allKeysAndAccessItemsReturned,
        'inspection_notes': cleanDamageDesc,
        if (inspectionReportPath != null)
          'inspection_report_path': inspectionReportPath,
        'inspection_photo_paths': inspectionPhotoPaths,
        'updated_at': now,
      };

      if (markCompleted) {
        updates['inspection_completed_at'] = now;
        updates['status'] = LeaseMoveOutStatus.inspected.value;
      }

      final row = await _client
          .from('lease_move_outs')
          .update(updates)
          .eq('id', moveOutId)
          .select()
          .single();

      await _client.from('lease_lifecycle_logs').insert({
        'org_id': orgId,
        'lease_id': leaseId,
        'actor_id': managerId,
        'action': markCompleted
            ? 'move_out_inspection_completed'
            : 'move_out_inspection_scheduled',
        'details': {
          'move_out_id': moveOutId,
          'inspector_name': inspectorName,
          'inspection_date': inspectionDate.toIso8601String(),
          'damage_found': damageFound,
          'all_keys_and_access_items_returned': allKeysAndAccessItemsReturned,
        },
      });

      return DataResponse(
        data: LeaseMoveOut.fromJson(Map<String, dynamic>.from(row)),
      );
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMoveOutRepo.saveInspection', e, stack),
      );
    }
  }

  Future<DataResponse<LeaseMoveOut>> saveDepositSettlement({
    required String moveOutId,
    required String leaseId,
    required String orgId,
    required String managerId,
    required double securityDepositAmount,
    required double deductionsAmount,
    String? deductionsNotes,
    required double outstandingDuesAmount,
    required DepositRefundStatus refundStatus,
    String? refundReference,
    LeaseMoveOutStatus? currentStatus,
  }) async {
    try {
      final now = DateTime.now().toUtc().toIso8601String();
      final refundable = LeaseLifecycleHelper.calculateRefundableDeposit(
        securityDeposit: securityDepositAmount,
        approvedDeductions: deductionsAmount,
        outstandingDues: outstandingDuesAmount,
      );

      final isApproved =
          refundStatus == DepositRefundStatus.approved ||
          refundStatus == DepositRefundStatus.processed;

      final updates = <String, dynamic>{
        'security_deposit_amount': securityDepositAmount,
        'deductions_amount': deductionsAmount,
        'deductions_notes': deductionsNotes?.isNotEmpty == true
            ? deductionsNotes
            : null,
        'outstanding_dues_amount': outstandingDuesAmount,
        'refundable_amount': refundable,
        'refund_status': refundStatus.value,
        'refund_reference': refundReference?.isNotEmpty == true
            ? refundReference
            : null,
        'updated_at': now,
      };

      if (isApproved) {
        updates['refund_approved_by'] = managerId;
        updates['refund_approved_at'] = now;
        if (currentStatus != LeaseMoveOutStatus.completed) {
          updates['status'] = LeaseMoveOutStatus.settled.value;
        }
      }

      if (refundStatus == DepositRefundStatus.processed) {
        updates['refund_processed_at'] = now;
      }

      final row = await _client
          .from('lease_move_outs')
          .update(updates)
          .eq('id', moveOutId)
          .select()
          .single();

      await _client.from('lease_lifecycle_logs').insert({
        'org_id': orgId,
        'lease_id': leaseId,
        'actor_id': managerId,
        'action': 'deposit_settlement_${refundStatus.value}',
        'details': {
          'move_out_id': moveOutId,
          'security_deposit': securityDepositAmount,
          'deductions': deductionsAmount,
          'outstanding_dues': outstandingDuesAmount,
          'refundable_amount': refundable,
          'refund_reference': refundReference,
        },
      });

      return DataResponse(
        data: LeaseMoveOut.fromJson(Map<String, dynamic>.from(row)),
      );
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMoveOutRepo.saveDepositSettlement', e, stack),
      );
    }
  }

  Future<DataResponse<void>> completeMoveOutAndCloseLease({
    required String moveOutId,
    required String managerId,
  }) async {
    try {
      await _client.rpc(
        'complete_move_out_and_close_lease',
        params: {'p_move_out_id': moveOutId, 'p_manager_id': managerId},
      );

      return DataResponse(data: null);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog(
          'LeaseMoveOutRepo.completeMoveOutAndCloseLease',
          e,
          stack,
        ),
      );
    }
  }
}
