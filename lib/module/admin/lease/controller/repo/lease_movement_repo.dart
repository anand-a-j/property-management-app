import 'dart:developer';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../core/api/data_response.dart';
import '../../../../../core/utils/error_log.dart';
import '../../../../auth/core/model/profile.dart';
import '../../../../auth/core/model/profile_details.dart';
import '../../model/lease.dart';
import '../../model/lease_co_occupant.dart';
import '../../model/lease_movement.dart';
import '../../model/lease_vehicle.dart';
import '../../model/tenant_onboarding_data.dart';

class LeaseMovementRepo {
  final SupabaseClient _client = Supabase.instance.client;

  static const String _movementSelect = '''
    *,
    co_occupants:lease_co_occupants(*),
    vehicles:lease_vehicles(*)
  ''';

  // GET MOVEMENTS FOR A LEASE (stepper history)
  Future<DataResponse<List<LeaseMovement>>> getMovements({
    required String leaseId,
  }) async {
    try {
      final data = await _client
          .from('lease_movements')
          .select(_movementSelect)
          .eq('lease_id', leaseId)
          .order('requested_at', ascending: true);

      final movements = (data as List)
          .map(
            (e) =>
                LeaseMovement.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList();

      return DataResponse(data: movements);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMovementRepo.getMovements', e, stack),
      );
    }
  }

  // GET SINGLE MOVEMENT BY ID
  Future<DataResponse<LeaseMovement>> getMovementById({
    required String movementId,
  }) async {
    try {
      final data = await _client
          .from('lease_movements')
          .select(_movementSelect)
          .eq('id', movementId)
          .single();

      return DataResponse(
        data: LeaseMovement.fromJson(Map<String, dynamic>.from(data)),
      );
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMovementRepo.getMovementById', e, stack),
      );
    }
  }

  // FETCH FULL ONBOARDING DATA (Tenant Onboarding Wizard & Manager Read-Only Review)
  Future<DataResponse<TenantOnboardingData>> getTenantOnboardingData({
    required String leaseId,
    String? movementId,
  }) async {
    try {
      final Map<String, dynamic> movementRow;

      if (movementId != null && movementId.isNotEmpty) {
        movementRow = await _client
            .from('lease_movements')
            .select(_movementSelect)
            .eq('id', movementId)
            .single();
      } else {
        movementRow = await _client
            .from('lease_movements')
            .select(_movementSelect)
            .eq('lease_id', leaseId)
            .eq('movement_type', 'move_in')
            .neq('status', 'cancelled')
            .order('created_at', ascending: false)
            .limit(1)
            .single();
      }

      final movement = LeaseMovement.fromJson(
        Map<String, dynamic>.from(movementRow),
      );

      final leaseRow = await _client
          .from('leases')
          .select('''
            *,
            resident:profiles!leases_resident_id_fkey(*),
            unit:units!leases_unit_id_fkey(
              id,
              name,
              community:communities!units_community_id_fkey(id, name)
            )
          ''')
          .eq('id', movement.leaseId)
          .single();

      final leaseMap = Map<String, dynamic>.from(leaseRow);
      final residentMap = Map<String, dynamic>.from(leaseMap['resident'] as Map);
      final unitMap = leaseMap['unit'] as Map?;
      final communityMap = unitMap?['community'] as Map?;

      final lease = Lease.fromJson(leaseMap);
      final profile = Profile.fromJson(residentMap);

      final detailsRow = await _client
          .from('profile_details')
          .select()
          .eq('profile_id', profile.id)
          .maybeSingle();

      final profileDetails = detailsRow == null
          ? null
          : ProfileDetails.fromJson(Map<String, dynamic>.from(detailsRow));

      return DataResponse(
        data: TenantOnboardingData(
          movement: movement,
          lease: lease,
          profile: profile,
          profileDetails: profileDetails,
          unitName: unitMap?['name']?.toString(),
          communityName: communityMap?['name']?.toString(),
          coOccupants: movement.coOccupants,
          vehicles: movement.vehicles,
        ),
      );
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMovementRepo.getTenantOnboardingData', e, stack),
      );
    }
  }

  // ONBOARDING TAB 1: SAVE PERSONAL DETAILS (prefilled from manager)
  Future<DataResponse<void>> savePersonalDetails({
    required String movementId,
    required String residentId,
    required String firstName,
    required String lastName,
    required String phone,
    required String emiratesId,
    String? nickname,
  }) async {
    try {
      final now = DateTime.now().toUtc().toIso8601String();
      final fullName = '$firstName $lastName'.trim();

      await _client
          .from('profiles')
          .update({
            'name': fullName,
            'phone': phone,
            'updated_at': now,
          })
          .eq('id', residentId);

      await _client.from('profile_details').upsert({
        'profile_id': residentId,
        'first_name': firstName,
        'last_name': lastName,
        'emirates_id': emiratesId,
        if (nickname != null)
          'nickname': nickname.isEmpty ? null : nickname,
        'invite_accepted_at': now,
        'updated_at': now,
      }, onConflict: 'profile_id');

      await _markInProgressIfNotStarted(movementId);

      return DataResponse(data: null);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMovementRepo.savePersonalDetails', e, stack),
      );
    }
  }

  // ONBOARDING TAB 2: SAVE IDENTITY VERIFICATION DOCUMENTS
  // Paths are uploaded first via DocumentRepo/DocumentCubit to private bucket.
  Future<DataResponse<void>> saveIdentityDocuments({
    required String movementId,
    required String residentId,
    required String emiratesIdDocPath,
    required String passportDocPath,
    required String visaDocPath,
  }) async {
    try {
      final now = DateTime.now().toUtc().toIso8601String();

      await _client.from('profile_details').upsert({
        'profile_id': residentId,
        'emirates_id_doc_path': emiratesIdDocPath,
        'passport_doc_path': passportDocPath,
        'visa_doc_path': visaDocPath,
        'updated_at': now,
      }, onConflict: 'profile_id');

      await _markInProgressIfNotStarted(movementId);

      return DataResponse(data: null);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMovementRepo.saveIdentityDocuments', e, stack),
      );
    }
  }

  // ONBOARDING TAB 3: SAVE CO-OCCUPANTS (normalized lease_co_occupants table)
  Future<DataResponse<List<LeaseCoOccupant>>> saveCoOccupants({
    required String leaseId,
    required String movementId,
    required List<LeaseCoOccupant> coOccupants,
  }) async {
    try {
      await _client
          .from('lease_co_occupants')
          .delete()
          .eq('movement_id', movementId);

      final rows = coOccupants
          .where((c) => c.name.trim().isNotEmpty)
          .map(
            (c) => {
              'lease_id': leaseId,
              'movement_id': movementId,
              'name': c.name.trim(),
              'relationship':
                  (c.relationship != null && c.relationship!.trim().isNotEmpty)
                  ? c.relationship!.trim()
                  : null,
            },
          )
          .toList();

      List<LeaseCoOccupant> saved = const [];
      if (rows.isNotEmpty) {
        final data = await _client
            .from('lease_co_occupants')
            .insert(rows)
            .select();

        saved = (data as List)
            .map(
              (e) =>
                  LeaseCoOccupant.fromJson(Map<String, dynamic>.from(e as Map)),
            )
            .toList();
      }

      await _markInProgressIfNotStarted(movementId);

      return DataResponse(data: saved);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMovementRepo.saveCoOccupants', e, stack),
      );
    }
  }

  // ONBOARDING TAB 4 (FINAL): SUBMIT ONBOARDING FOR MANAGER APPROVAL
  Future<DataResponse<LeaseMovement>> submitOnboarding({
    required String movementId,
    bool rulesAccepted = true,
  }) async {
    try {
      if (!rulesAccepted) {
        return DataResponse(
          error: 'Please accept the community rules to continue.',
        );
      }

      final now = DateTime.now().toUtc().toIso8601String();

      final data = await _client
          .from('lease_movements')
          .update({
            'status': 'submitted',
            'lease_reviewed_at': now,
            'rules_accepted': true,
            'onboarding_submitted_at': now,
            'manager_rejection_reason': null,
            'updated_at': now,
          })
          .eq('id', movementId)
          .inFilter('status', ['not_started', 'in_progress', 'rejected'])
          .select(_movementSelect)
          .single();

      return DataResponse(
        data: LeaseMovement.fromJson(Map<String, dynamic>.from(data)),
      );
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMovementRepo.submitOnboarding', e, stack),
      );
    }
  }

  // MANAGER APPROVES MOVE-IN ONBOARDING
  // Atomic RPC: move_in -> approved, lease -> active, auto-creates payment schedules.
  Future<DataResponse<void>> approveOnboardingByManager({
    required String movementId,
    required String managerId,
  }) async {
    try {
      await _client.rpc(
        'approve_move_in_onboarding',
        params: {'p_movement_id': movementId, 'p_manager_id': managerId},
      );

      return DataResponse(data: null);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog(
          'LeaseMovementRepo.approveOnboardingByManager',
          e,
          stack,
        ),
      );
    }
  }

  // MANAGER REJECTS / REQUESTS CHANGES ON MOVE-IN ONBOARDING
  // Keeps lease in awaiting_move_in, records reason, and triggers rejection email.
  Future<DataResponse<void>> rejectOnboardingByManager({
    required String movementId,
    required String leaseId,
    required String managerId,
    required String reason,
  }) async {
    try {
      await _client.rpc(
        'reject_move_in_onboarding',
        params: {
          'p_movement_id': movementId,
          'p_manager_id': managerId,
          'p_reason': reason,
        },
      );

      await _sendTenantRejectionEmail(
        leaseId: leaseId,
        movementId: movementId,
        reason: reason,
      );

      return DataResponse(data: null);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog(
          'LeaseMovementRepo.rejectOnboardingByManager',
          e,
          stack,
        ),
      );
    }
  }

  // RESIDENT POST-APPROVAL: SUBMIT MOVE-IN DETAILS (VEHICLES, ACCESS CARDS, DATE/TIME)
  Future<DataResponse<LeaseMovement>> submitMoveInDetails({
    required String leaseId,
    required String movementId,
    required bool hasVehicle,
    required List<LeaseVehicle> vehicles,
    int? accessCardsCount,
    required DateTime preferredMoveInAt,
  }) async {
    try {
      await _client
          .from('lease_vehicles')
          .delete()
          .eq('movement_id', movementId);

      if (hasVehicle) {
        final rows = vehicles
            .where(
              (v) =>
                  v.vehicleType.trim().isNotEmpty &&
                  v.registrationNumber.trim().isNotEmpty,
            )
            .map(
              (v) => {
                'lease_id': leaseId,
                'movement_id': movementId,
                'vehicle_type': v.vehicleType.trim(),
                'registration_number': v.registrationNumber.trim(),
              },
            )
            .toList();

        if (rows.isNotEmpty) {
          await _client.from('lease_vehicles').insert(rows);
        }
      }

      final now = DateTime.now().toUtc().toIso8601String();

      final data = await _client
          .from('lease_movements')
          .update({
            'has_vehicle': hasVehicle,
            'access_cards_count': accessCardsCount,
            'preferred_move_in_at': preferredMoveInAt.toUtc().toIso8601String(),
            'move_in_details_submitted_at': now,
            'updated_at': now,
          })
          .eq('id', movementId)
          .eq('status', 'approved')
          .select(_movementSelect)
          .single();

      return DataResponse(
        data: LeaseMovement.fromJson(Map<String, dynamic>.from(data)),
      );
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMovementRepo.submitMoveInDetails', e, stack),
      );
    }
  }

  // SECURITY APPROVES MOVE-IN CHECK-IN (transitions move-in to security_approved)
  Future<DataResponse<void>> completeBySecurity({
    required String movementId,
    required String securityId,
  }) async {
    try {
      await _client.rpc(
        'complete_movement_by_security',
        params: {'p_movement_id': movementId, 'p_security_id': securityId},
      );

      return DataResponse(data: null);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMovementRepo.completeBySecurity', e, stack),
      );
    }
  }

  // MANAGER GIVES FINAL APPROVAL TO COMPLETE ENTIRE MOVE-IN
  Future<DataResponse<void>> completeMoveInByManager({
    required String movementId,
    required String managerId,
  }) async {
    try {
      await _client.rpc(
        'complete_move_in_by_manager',
        params: {'p_movement_id': movementId, 'p_manager_id': managerId},
      );

      return DataResponse(data: null);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMovementRepo.completeMoveInByManager', e, stack),
      );
    }
  }

  // SECURITY REJECTS CHECK-IN / CHECK-OUT
  Future<DataResponse<void>> rejectBySecurity({
    required String movementId,
    required String securityId,
    required String reason,
  }) async {
    try {
      await _client
          .from('lease_movements')
          .update({
            'status': 'rejected',
            'security_reviewed_by': securityId,
            'security_reviewed_at': DateTime.now().toUtc().toIso8601String(),
            'security_rejection_reason': reason,
          })
          .eq('id', movementId)
          .eq('status', 'approved');

      return DataResponse(data: null);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMovementRepo.rejectBySecurity', e, stack),
      );
    }
  }

  // MOVE-OUT: RESIDENT OR MANAGER CREATES MOVE-OUT REQUEST
  Future<DataResponse<LeaseMovement>> createMoveOutRequest({
    required String leaseId,
    required String requestedBy,
  }) async {
    try {
      final data = await _client
          .from('lease_movements')
          .insert({
            'lease_id': leaseId,
            'movement_type': 'move_out',
            'status': 'submitted',
            'requested_by': requestedBy,
          })
          .select(_movementSelect)
          .single();

      return DataResponse(
        data: LeaseMovement.fromJson(Map<String, dynamic>.from(data)),
      );
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMovementRepo.createMoveOutRequest', e, stack),
      );
    }
  }

  // MOVE-OUT: MANAGER APPROVES MOVE-OUT REQUEST
  Future<DataResponse<void>> approveMoveOutByManager({
    required String movementId,
    required String managerId,
  }) async {
    try {
      await _client
          .from('lease_movements')
          .update({
            'status': 'approved',
            'manager_reviewed_by': managerId,
            'manager_reviewed_at': DateTime.now().toUtc().toIso8601String(),
            'manager_rejection_reason': null,
          })
          .eq('id', movementId)
          .eq('movement_type', 'move_out')
          .eq('status', 'submitted');

      return DataResponse(data: null);
    } catch (e, stack) {
      return DataResponse(
        error: errorlog('LeaseMovementRepo.approveMoveOutByManager', e, stack),
      );
    }
  }

  Future<void> _markInProgressIfNotStarted(String movementId) async {
    await _client
        .from('lease_movements')
        .update({
          'status': 'in_progress',
          'updated_at': DateTime.now().toUtc().toIso8601String(),
        })
        .eq('id', movementId)
        .eq('status', 'not_started');
  }

  Future<void> _sendTenantRejectionEmail({
    required String leaseId,
    required String movementId,
    required String reason,
  }) async {
    try {
      final res = await _client.functions.invoke(
        'send-tenant-email',
        body: {
          'type': 'rejection',
          'lease_id': leaseId,
          'movement_id': movementId,
          'reason': reason,
        },
      );

      if (res.status < 200 || res.status >= 300) {
        log(
          'LeaseMovementRepo._sendTenantRejectionEmail non-2xx '
          '(${res.status}): ${res.data}',
        );
      }
    } catch (e, stack) {
      log(
        'LeaseMovementRepo._sendTenantRejectionEmail skipped/failed: $e',
        stackTrace: stack,
      );
    }
  }
}
