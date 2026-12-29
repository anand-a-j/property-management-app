import 'dart:developer';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../core/api/data_response.dart';
import '../../../../../core/utils/error_log.dart';
import '../../model/lease_lifecycle_log.dart';
import '../../model/lease_renewal.dart';

class LeaseRenewalRepo {
  final SupabaseClient _client = Supabase.instance.client;

  static const String _renewalSelect = '''
    *,
    current_lease:leases!lease_renewals_current_lease_id_fkey(*),
    new_lease:leases!lease_renewals_new_lease_id_fkey(*)
  ''';

  Future<DataResponse<LeaseRenewal?>> getRenewalForLease({
    required String leaseId,
  }) async {
    try {
      final data = await _client
          .from('lease_renewals')
          .select(_renewalSelect)
          .eq('current_lease_id', leaseId)
          .neq('status', 'cancelled')
          .order('created_at', ascending: false)
          .limit(1)
          .maybeSingle();

      if (data == null) {
        return DataResponse(data: null);
      }

      return DataResponse(
        data: LeaseRenewal.fromJson(Map<String, dynamic>.from(data)),
      );
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseRenewalRepo.getRenewalForLease', e, stack),
      );
    }
  }

  Future<DataResponse<LeaseRenewal>> getRenewalById({
    required String renewalId,
  }) async {
    try {
      final data = await _client
          .from('lease_renewals')
          .select(_renewalSelect)
          .eq('id', renewalId)
          .single();

      return DataResponse(
        data: LeaseRenewal.fromJson(Map<String, dynamic>.from(data)),
      );
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseRenewalRepo.getRenewalById', e, stack),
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
        error: errorlog('LeaseRenewalRepo.getLifecycleLogs', e, stack),
      );
    }
  }

  Future<DataResponse<LeaseRenewal>> initiateRenewalProposal({
    required String leaseId,
    required String managerId,
    required double proposedRent,
    String? proposalNotes,
  }) async {
    try {
      final renewalId = await _client.rpc(
        'initiate_renewal_proposal',
        params: {
          'p_lease_id': leaseId,
          'p_manager_id': managerId,
          'p_proposed_rent': proposedRent,
          'p_proposal_notes': proposalNotes,
        },
      );

      final renewalRes = await getRenewalById(renewalId: renewalId.toString());
      if (renewalRes.hasError || renewalRes.data == null) {
        return DataResponse(
          error: renewalRes.error ?? 'Failed to load created renewal proposal',
        );
      }

      final renewal = renewalRes.data!;

      await _invokeTenantEmail(
        type: 'renewal_proposal',
        leaseId: leaseId,
        extra: {
          'proposed_rent': proposedRent,
          'confirmation_deadline': renewal.confirmationDeadline
              .toIso8601String()
              .split('T')
              .first,
        },
      );

      return DataResponse(data: renewal);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseRenewalRepo.initiateRenewalProposal', e, stack),
      );
    }
  }

  Future<DataResponse<void>> recordTenantDecision({
    required String renewalId,
    required String leaseId,
    required String residentId,
    required String decision,
    String? reason,
  }) async {
    try {
      await _client.rpc(
        'record_tenant_renewal_decision',
        params: {
          'p_renewal_id': renewalId,
          'p_resident_id': residentId,
          'p_decision': decision,
          'p_reason': reason,
        },
      );

      if (decision == 'move_out') {
        await _invokeTenantEmail(
          type: 'move_out_initiated',
          leaseId: leaseId,
        );
      }

      return DataResponse(data: null);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseRenewalRepo.recordTenantDecision', e, stack),
      );
    }
  }

  Future<DataResponse<String>> prepareRenewalLeaseTerms({
    required String renewalId,
    required String currentLeaseId,
    required String managerId,
    required String leaseNumber,
    required DateTime startDate,
    required DateTime endDate,
    required double annualRent,
    required double securityDeposit,
    required String paymentFrequency,
    required int numberOfCheques,
    String? description,
    String? leaseUrl,
  }) async {
    try {
      final newLeaseId = await _client.rpc(
        'prepare_renewal_lease_terms',
        params: {
          'p_renewal_id': renewalId,
          'p_manager_id': managerId,
          'p_lease_number': leaseNumber,
          'p_start_date': startDate.toIso8601String().split('T').first,
          'p_end_date': endDate.toIso8601String().split('T').first,
          'p_annual_rent': annualRent,
          'p_security_deposit': securityDeposit,
          'p_payment_frequency': paymentFrequency,
          'p_number_of_cheques': numberOfCheques,
          'p_description': description,
          'p_lease_url': leaseUrl,
        },
      );

      await _invokeTenantEmail(
        type: 'renewal_terms_shared',
        leaseId: newLeaseId.toString(),
      );

      return DataResponse(data: newLeaseId.toString());
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseRenewalRepo.prepareRenewalLeaseTerms', e, stack),
      );
    }
  }

  Future<DataResponse<void>> submitTenantRenewalAcceptance({
    required String renewalId,
    required String residentId,
    required String chequeNumber,
    required String chequeBankName,
    required DateTime chequeDate,
    required double chequeAmount,
    String? chequeCopyPath,
  }) async {
    try {
      await _client.rpc(
        'submit_tenant_renewal_acceptance',
        params: {
          'p_renewal_id': renewalId,
          'p_resident_id': residentId,
          'p_cheque_number': chequeNumber,
          'p_cheque_bank_name': chequeBankName,
          'p_cheque_date': chequeDate.toIso8601String().split('T').first,
          'p_cheque_amount': chequeAmount,
          'p_cheque_copy_path': chequeCopyPath,
        },
      );

      return DataResponse(data: null);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog(
          'LeaseRenewalRepo.submitTenantRenewalAcceptance',
          e,
          stack,
        ),
      );
    }
  }

  Future<DataResponse<String>> activateRenewalLease({
    required String renewalId,
    required String managerId,
    bool activateImmediately = false,
  }) async {
    try {
      final status = await _client.rpc(
        'activate_renewal_lease',
        params: {
          'p_renewal_id': renewalId,
          'p_manager_id': managerId,
          'p_activate_immediately': activateImmediately,
        },
      );

      return DataResponse(data: status?.toString() ?? 'scheduled');
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseRenewalRepo.activateRenewalLease', e, stack),
      );
    }
  }

  Future<DataResponse<void>> cancelRenewal({
    required String renewalId,
    required String leaseId,
    required String orgId,
    required String managerId,
    String? reason,
  }) async {
    try {
      await _client
          .from('lease_renewals')
          .update({
            'status': 'cancelled',
            'updated_at': DateTime.now().toUtc().toIso8601String(),
          })
          .eq('id', renewalId);

      await _client.from('lease_lifecycle_logs').insert({
        'org_id': orgId,
        'lease_id': leaseId,
        'actor_id': managerId,
        'action': 'renewal_cancelled',
        'details': {
          'renewal_id': renewalId,
          if (reason != null && reason.trim().isNotEmpty)
            'reason': reason.trim(),
        },
      });

      return DataResponse(data: null);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseRenewalRepo.cancelRenewal', e, stack),
      );
    }
  }

  Future<void> _invokeTenantEmail({
    required String type,
    required String leaseId,
    Map<String, dynamic>? extra,
  }) async {
    try {
      final res = await _client.functions.invoke(
        'send-tenant-email',
        body: {'type': type, 'lease_id': leaseId, ...?extra},
      );
      if (res.status < 200 || res.status >= 300) {
        log('LeaseRenewalRepo._invokeTenantEmail ($type) ${res.status}: ${res.data}');
      }
    } catch (e, stack) {
      log('LeaseRenewalRepo._invokeTenantEmail skipped/failed: $e',
          stackTrace: stack);
    }
  }
}
