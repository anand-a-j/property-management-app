# Tenant Onboarding, Lease & Move-In — Supabase Setup & BLoC ↔ UI Binding Guide

This document explains:
1. **Manual Supabase steps** to apply the database migration, storage policies, and Resend email Edge Function.
2. **Exact updates needed in existing untouched UI files** to fix compile errors and adopt the new workflow.
3. **Complete BLoC ↔ UI binding guide** for every screen and tab across Manager, Resident, and Security roles.

---

## 1. Manual Supabase Setup Checklist

### 1.1 Apply the Database Migration
Run the new migration file on your Supabase project:
- File: `supabase/migrations/20261212100000_tenant_onboarding_and_move_in_workflow.sql`
- Using Supabase CLI:
  ```bash
  supabase db push
  ```
- Or paste the SQL directly into **Supabase Dashboard → SQL Editor → Run**.

**What this migration creates/updates:**
- `public.profile_details`: adds `emirates_id_doc_path`, `passport_doc_path`, `visa_doc_path`, `invite_accepted_at`.
- `public.leases`: adds `'awaiting_move_in'` to `leases_status_check` and updates `idx_one_active_lease_per_unit` to protect both `'awaiting_move_in'` and `'active'` leases.
- `public.lease_movements`: migrates legacy statuses safely and updates `status` check to `'not_started'`, `'in_progress'`, `'submitted'`, `'approved'`, `'rejected'`, `'completed'`, `'cancelled'`, plus adds `invited_at`, `onboarding_submitted_at`, `lease_reviewed_at`, `rules_accepted`, `has_vehicle`, `access_cards_count`, `preferred_move_in_at`, `move_in_details_submitted_at`, and `updated_at` trigger.
- New normalized tables:
  - `public.lease_co_occupants` (`id`, `lease_id`, `movement_id`, `name`, `phone`, timestamps)
  - `public.lease_vehicles` (`id`, `lease_id`, `movement_id`, `vehicle_type`, `registration_number`, timestamps)
- Updated/new RPC functions:
  - `assign_lease_to_unit(p_lease_id, p_unit_id)` → sets lease to `awaiting_move_in` & creates `move_in` row with `status = 'not_started'` (no payments generated yet).
  - `approve_move_in_onboarding(p_movement_id, p_manager_id)` → sets move-in to `approved`, sets lease to `active`, and auto-generates security deposit + rent installment rows in `payments`.
  - `reject_move_in_onboarding(p_movement_id, p_manager_id, p_reason)` → sets move-in to `rejected` with reason (lease stays `awaiting_move_in`).
  - `complete_movement_by_security(p_movement_id, p_security_id)` → sets movement to `completed` (and for `move_out`, sets lease to `terminated`).
- Updated views:
  - `resident_list_view` (supports `invited`, `onboarding`, `current`, `exited` + exposes `latest_lease_id`, `latest_lease_status`, `latest_move_in_id`, `latest_move_in_status`).
  - `resident_lease_details` (exposes `move_in_id`, `move_in_status`, `manager_rejection_reason`, `onboarding_submitted_at`, `preferred_move_in_at`, `move_in_details_submitted_at`).
  - `security_lease_movements_view` (exposes `has_vehicle`, `access_cards_count`, `preferred_move_in_at`, `move_in_details_submitted_at`, `vehicles`, `co_occupants`, `community_name`, `resident_phone`).

### 1.2 Verify Supabase Storage Policy (`documents` bucket)
Resident identity documents are uploaded using `DocumentRepo.uploadDocument(file: ..., folder: 'residents/$residentId')` into the existing private `documents` bucket.
Ensure authenticated users (residents & managers) can upload/read in `documents`:
```sql
-- Run in Supabase SQL Editor if residents receive a Storage 403 error
create policy "authenticated_upload_documents"
on storage.objects for insert to authenticated
with check (bucket_id = 'documents');

create policy "authenticated_read_documents"
on storage.objects for select to authenticated
using (bucket_id = 'documents');
```

### 1.3 Deploy the Email Edge Function (Resend)
- File: `supabase/functions/send-tenant-email/index.ts`
- Set secrets in Supabase:
  ```bash
  supabase secrets set RESEND_API_KEY=re_xxxxxxxxx
  supabase secrets set EMAIL_FROM="Naseem Property <noreply@yourdomain.com>"
  supabase secrets set ANDROID_APP_URL="https://play.google.com/store/apps/details?id=your.app.id"
  supabase secrets set IOS_APP_URL="https://apps.apple.com/app/idYOUR_APP_ID"
  ```
- Deploy:
  ```bash
  supabase functions deploy send-tenant-email
  ```
> **Note:** Email invocation in `LeaseRepo.assignLeaseToUnit` and `LeaseMovementRepo.rejectOnboardingByManager` is non-blocking. If you haven't deployed the Edge Function yet during local testing, DB operations still succeed and the skipped email is logged.

### 1.4 Future OTP Verification & Set Password Readiness
When you later switch from manager-set password to OTP invite + set password:
- Keep all onboarding tables and BLoCs untouched.
- Update the `create-managed-user` Edge Function to invite without password (or send OTP).
- `profile_details.invite_accepted_at` is already in the schema and automatically populated when the tenant completes Step 1.

---

## 2. Status Reference

| Domain | Enum (`lib/core/enum/`) | Values |
|---|---|---|
| **Resident** | `ResidentStatus` | `invited`, `onboarding`, `current`, `exited` |
| **Lease** | `LeaseStatus` | `draft`, `awaitingMoveIn`, `active`, `endingSoon` *(derived via `lease.effectiveStatus`)*, `expired`, `terminated`, `cancelled` |
| **Move-In** | `LeaseMovementStatus` | `notStarted`, `inProgress`, `submitted`, `approved`, `rejected` *(label: Changes Requested)*, `completed`, `cancelled` |

---

## 3. BLoCs Registered in `lib/main.dart`

Both BLoCs are already provided globally in `lib/main.dart`:
- **`LeaseMovementBloc`** (`lib/module/admin/lease/controller/blocs/bloc/lease_movement_bloc.dart`)
  — Lease history stepper, Manager approve/reject onboarding, Move-out requests, Security complete/reject.
- **`TenantOnboardingBloc`** (`lib/module/resident/onboarding/controller/bloc/tenant_onboarding_bloc.dart`)
  — Tenant multi-tab onboarding wizard, Manager read-only review fetch, Post-approval move-in logistics.

---

## 4. Manager Flow — BLoC ↔ UI Binding

### 4.1 Create Tenant (Status: `Invited`)
- Keep existing `SignUpScreen(type: SignUpType.resident)` → dispatches `AuthSignUp(..., isManagedCreation: true)`.
- Newly created resident appears in `ResidentListBloc` with `resident.residentStatus == ResidentStatus.invited`.

### 4.2 Create Draft Lease
- Keep existing `AddLeaseScreen` → dispatches `AddLease(..., status: LeaseStatus.draft.value)`.

### 4.3 Assign Unit & Invite (`Draft` → `Awaiting Move-in`)
- Keep existing button (rename label to **"Assign & Invite"** if desired) → dispatches:
  ```dart
  context.read<ActiveLeaseBloc>().add(
    AssignLeaseToUnit(leaseId: lease.id, unitId: unit.id!),
  );
  ```
- Listen on `ActiveLeaseBloc`:
  - `LeaseAssignLoading` → button `isLoading: true`
  - `LeaseAssignSuccess` → show snackbar `"Lease assigned and invitation sent"`, refresh `ActiveLeaseBloc` & `LeaseListBloc`.
  - `ActiveLeaseFailed` → `Snack.error(state.message)`.

### 4.4 Manager Resident List — Onboarding Completed Badge
- Model: `ResidentListResponse` now has:
  - `resident.residentStatus` (`invited`, `onboarding`, `current`, `exited`)
  - `resident.latestLeaseId`, `resident.latestLeaseStatus`
  - `resident.latestMoveInId`, `resident.latestMoveInStatus`
  - `resident.isOnboardingReadyForReview` (`true` when `latestMoveInStatus == LeaseMovementStatus.submitted`)
- In `ResidentCard`:
  - Show status tag using `resident.residentStatus.label` / `resident.residentStatus.color`.
  - When `resident.isOnboardingReadyForReview` is `true`, show a badge (e.g., `"Onboarding Submitted – Tap to Review"`) and navigate to your **Manager Onboarding Review Screen** passing `leaseId: resident.latestLeaseId!`, `movementId: resident.latestMoveInId!`.

### 4.5 Manager Read-Only Verification Screen (Approve / Reject)
Reuse the same onboarding tabs in **read-only mode** (`isReadOnly: true`) using `TenantOnboardingBloc` + `LeaseMovementBloc`:

1. **Load data in `initState`:**
   ```dart
   context.read<TenantOnboardingBloc>().add(
     LoadTenantOnboarding(leaseId: widget.leaseId, movementId: widget.movementId),
   );
   ```
2. **Render with `BlocBuilder<TenantOnboardingBloc, TenantOnboardingState>`:**
   - `TenantOnboardingLoading` → `CircularProgressIndicator`
   - `TenantOnboardingLoaded` → render `state.data` (`TenantOnboardingData`):
     - Personal Details: `data.profile.phone`, `data.profileDetails?.firstName`, `lastName`, `emiratesId`
     - Identity Docs: `data.profileDetails?.emiratesIdDocPath`, `passportDocPath`, `visaDocPath` — preview via `DocumentRepo().getDocumentUrl(path: docPath)` + `DocumentViewerScreen`
     - Co-Occupants: `data.coOccupants` (`name`, `phone`)
     - Lease Agreement: `data.lease` (`leaseNumber`, `startDate`, `endDate`, `annualRent`, `securityDeposit`, `paymentFrequency`, `numberOfCheques`, `leaseUrl`)
     - Payment Schedule Preview: `data.paymentSchedulePreview` (`List<PaymentScheduleItem>`)
   - `TenantOnboardingFailed` → `ErrorStateView(message: state.message, retryOnTap: ...)`
3. **Approve / Reject actions (show when `data.movement.status == LeaseMovementStatus.submitted`):**
   - **Approve:**
     ```dart
     context.read<LeaseMovementBloc>().add(
       ApproveOnboardingByManagerEvent(
         movementId: data.movement.id,
         managerId: authentication.profile!.id,
       ),
     );
     ```
   - **Reject (show `ReasonDialogBody` first):**
     ```dart
     context.read<LeaseMovementBloc>().add(
       RejectOnboardingByManagerEvent(
         movementId: data.movement.id,
         leaseId: data.lease.id,
         managerId: authentication.profile!.id,
         reason: reason,
       ),
     );
     ```
4. **Side effects with `BlocListener<LeaseMovementBloc, LeaseMovementState>`:**
   - Button loading: `context.select<LeaseMovementBloc, bool>((b) => b.state is LeaseMovementActionLoading)`
   - `LeaseMovementActionSuccess` → `Snack.success(state.message)`, refresh `ResidentListBloc` / `LeaseListBloc` / `PaymentListBloc`, and `context.pop()`.
   - `LeaseMovementFailed` → `Snack.error(state.message)`.

---

## 5. Resident Flow — BLoC ↔ UI Binding

### 5.1 Entry Routing on Resident Dashboard (`ResidentDashboardScreen`)
`ResidentDetailsBloc` returns `List<ResidentLeaseDetails>`. Pick the primary lease (`active` or `awaitingMoveIn`), then route using the built-in helpers on `ResidentLeaseDetails`:

```dart
final primaryLease = state.details
    .cast<ResidentLeaseDetails?>()
    .firstWhere(
      (l) =>
          l?.leaseStatus == LeaseStatus.active ||
          l?.leaseStatus == LeaseStatus.awaitingMoveIn,
      orElse: () => null,
    );

if (primaryLease == null) {
  // EmptyStateView: "No lease assigned yet."
} else if (primaryLease.needsOnboarding) {
  // Show Onboarding CTA or redirect to TenantOnboardingScreen(
  //   leaseId: primaryLease.leaseId,
  //   movementId: primaryLease.moveInId,
  // )
  // If primaryLease.moveInStatus == LeaseMovementStatus.rejected,
  // display primaryLease.managerRejectionReason in a warning banner.
} else if (primaryLease.isWaitingForManagerApproval) {
  // Full-screen centered friendly view:
  // "Your onboarding details have been submitted and are waiting for manager approval."
} else if (primaryLease.needsMoveInDetails) {
  // Manager approved! Show banner / navigate to MoveInDetailsScreen(
  //   leaseId: primaryLease.leaseId,
  //   movementId: primaryLease.moveInId!,
  // )
} else {
  // Normal Active Resident Dashboard (existing ResidentDashCard)
}
```

### 5.2 Tenant Onboarding Multi-Tab Screen (`TenantOnboardingBloc`)
Dispatch once in `initState`:
```dart
context.read<TenantOnboardingBloc>().add(
  LoadTenantOnboarding(leaseId: widget.leaseId, movementId: widget.movementId),
);
```

Wrap the screen in `BlocListener<TenantOnboardingBloc, TenantOnboardingState>`:
```dart
BlocListener<TenantOnboardingBloc, TenantOnboardingState>(
  listener: (context, state) {
    if (state is TenantOnboardingStepSaved) {
      Snack.success(state.message);
      switch (state.step) {
        case TenantOnboardingStep.personalDetails:
          _goToTab(1); // Identity Verification
        case TenantOnboardingStep.identityVerification:
          _goToTab(2); // Co-Occupants
        case TenantOnboardingStep.coOccupants:
          _goToTab(3); // Lease Review (Agreement / Payment Schedule / Rules)
      }
    } else if (state is TenantOnboardingSubmitted) {
      Snack.success(state.message);
      // Navigate to full-screen "Waiting for Manager Approval" view
      // and refresh ResidentDetailsBloc
    } else if (state is TenantOnboardingFailed) {
      Snack.error(state.message);
    }
  },
  child: ...,
)
```

Button loading selector for every tab's Continue button:
```dart
final isSaving = context.select<TenantOnboardingBloc, bool>(
  (bloc) => bloc.state is TenantOnboardingSaving,
);
```

#### Tab 1: Personal Details (Prefilled)
- Prefill controllers from loaded `TenantOnboardingData`:
  - `_firstNameCtrl.text = data.profileDetails?.firstName ?? ''`
  - `_lastNameCtrl.text = data.profileDetails?.lastName ?? ''`
  - `_emiratesIdCtrl.text = data.profileDetails?.emiratesId ?? ''`
  - `_phoneCtrl.text = data.profile.phone ?? ''`
- On Continue (after form validation):
  ```dart
  context.read<TenantOnboardingBloc>().add(
    SaveOnboardingPersonalDetails(
      leaseId: data.lease.id,
      movementId: data.movement.id,
      residentId: data.profile.id,
      firstName: _firstNameCtrl.text,
      lastName: _lastNameCtrl.text,
      phone: _phoneCtrl.text,
      emiratesId: _emiratesIdCtrl.text,
    ),
  );
  ```

#### Tab 2: Identity Verification (Emirates ID, Passport, Visa)
- Use 3 separate `DocumentCubit` instances (or 3 `DocumentPicker` widgets) initialized with existing paths:
  - `data.profileDetails?.emiratesIdDocPath`
  - `data.profileDetails?.passportDocPath`
  - `data.profileDetails?.visaDocPath`
- On Continue:
  1. Upload any newly selected files via `DocumentCubit.upload(folder: 'residents/${data.profile.id}')` (retain existing path if unchanged).
  2. Validate all 3 paths are non-empty.
  3. Dispatch:
     ```dart
     context.read<TenantOnboardingBloc>().add(
       SaveOnboardingIdentityDocs(
         leaseId: data.lease.id,
         movementId: data.movement.id,
         residentId: data.profile.id,
         emiratesIdDocPath: emiratesIdPath,
         passportDocPath: passportPath,
         visaDocPath: visaPath,
       ),
     );
     ```

#### Tab 3: Co-Occupants
- Initialize a local `List<LeaseCoOccupant>` from `data.coOccupants`.
- Let the user add/update/remove `(name, phone)` entries locally.
- On Continue:
  ```dart
  context.read<TenantOnboardingBloc>().add(
    SaveOnboardingCoOccupants(
      leaseId: data.lease.id,
      movementId: data.movement.id,
      coOccupants: _coOccupants,
    ),
  );
  ```

#### Tab 4: Lease Review (Nested Sub-Tabs)
1. **Lease Agreement sub-tab**: display `data.lease` fields + optional "View Lease PDF" button (`DocumentRepo().getDocumentUrl(path: data.lease.leaseUrl!)`).
2. **Payment Schedule sub-tab**: render `data.paymentSchedulePreview` (`title`, `dueDate`, `amount`). *(Preview only — real rows are created in `payments` automatically upon manager approval.)*
3. **Community Rules sub-tab**: render `kDefaultCommunityRules` (from `lib/core/utils/payment_schedule_preview.dart`).
- On final **Continue / Submit** button:
  ```dart
  context.read<TenantOnboardingBloc>().add(
    SubmitTenantOnboarding(
      leaseId: data.lease.id,
      movementId: data.movement.id,
      rulesAccepted: true,
    ),
  );
  ```

### 5.3 Post-Approval Move-In Details Screen (`TenantOnboardingBloc`)
Shown after manager approves (`leaseStatus == active` and `moveInStatus == approved` and `moveInDetailsSubmittedAt == null`):

1. Collect:
   - `bool _hasVehicle` (Yes / No toggle)
   - `List<LeaseVehicle>` (`vehicleType`, `registrationNumber`) when `_hasVehicle == true`
   - `int? _accessCardsCount` (optional)
   - `DateTime _preferredMoveInAt` (date + time picker — free selection, no fixed slots)
2. Dispatch:
   ```dart
   context.read<TenantOnboardingBloc>().add(
     SubmitMoveInLogistics(
       leaseId: widget.leaseId,
       movementId: widget.movementId,
       hasVehicle: _hasVehicle,
       vehicles: _hasVehicle ? _vehicles : const [],
       accessCardsCount: _accessCardsCount,
       preferredMoveInAt: _preferredMoveInAt,
     ),
   );
   ```
3. Listen for `TenantMoveInLogisticsSubmitted`:
   - `Snack.success(state.message)`
   - Refresh `ResidentDetailsBloc` (`FetchResidentDetails`)
   - Navigate to Resident Dashboard.

---

## 6. Updating Untouched Existing UI Files (10 Compile Errors to Fix)

Only **2 existing UI files** currently have compile errors because they reference the old `LeaseMovementBloc` / `LeaseMovementStatus`:

### 6.1 `lib/module/admin/lease/view/details/widgets/lease_history_stepper.dart` (9 errors)
Replace old BLoC state/event names and enum values:
- State checks in `BlocConsumer<LeaseMovementBloc, LeaseMovementState>`:
  - `LeaseMovementSuccess<List<LeaseMovement>>` → `LeaseMovementsLoaded` (`state.movements`)
  - `LeaseMovementSuccess` (action) → `LeaseMovementActionSuccess` (`state.message`)
  - Busy check: `state is LeaseMovementLoading || state is LeaseMovementActionLoading`
- Event dispatches:
  - Request move-out → `CreateMoveOutEvent(leaseId: widget.lease.id, requestedBy: widget.currentUserId)` *(move-in is now auto-created on Assign & Invite)*
  - Manager approve onboarding → `ApproveOnboardingByManagerEvent(movementId: m.id, managerId: widget.currentUserId)` (or `ApproveMoveOutByManagerEvent` for `move_out`)
  - Manager reject onboarding → `RejectOnboardingByManagerEvent(movementId: m.id, leaseId: widget.lease.id, managerId: widget.currentUserId, reason: reason)`
  - Security accept / reject → `CompleteMovementBySecurityEvent` / `RejectMovementBySecurityEvent` *(unchanged signatures!)*
- Recommended Stepper Stages for a Move-In (`m.isMoveIn`):
  1. **Lease Created** (`lease.createdAt`) → `completed`
  2. **Tenant Invited (Awaiting Move-in)** (`m.invitedAt`) → `completed` once `m.invitedAt != null`
  3. **Tenant Onboarding** (`m.onboardingSubmittedAt`):
     - `notStarted` → `pending` ("Not Started")
     - `inProgress` → `active` ("In Progress")
     - `rejected` → `rejected` ("Changes Requested", subtitle: `m.managerRejectionReason`)
     - `submitted` / `approved` / `completed` → `completed` ("Onboarding Submitted")
  4. **Manager Approval** (`m.managerReviewedAt`):
     - `submitted` → `active` (show Approve / Reject actions when `!widget.isFromResident`)
     - `rejected` → `rejected` (subtitle: `m.managerRejectionReason`)
     - `approved` / `completed` → `completed` ("Approved – Lease Active")
     - otherwise → `pending`
  5. **Move-In Details & Schedule** (`m.moveInDetailsSubmittedAt`, subtitle: `m.preferredMoveInAt`):
     - `approved` & `moveInDetailsSubmittedAt == null` → `active` ("Awaiting Tenant Move-In Details")
     - `moveInDetailsSubmittedAt != null` → `completed` ("Scheduled for ...")
     - otherwise → `pending`
  6. **Security Check-In** (`m.securityReviewedAt`):
     - `m.isReadyForSecurity` → `active` (show Security Accept / Reject actions if `!widget.isFromResident`)
     - `completed` → `completed` ("Move-In Completed", date: `m.completedAt`)
     - otherwise → `pending`
  7. **Lease Expired / Terminated** → `completed` if `_leaseEnded`, else `pending`.

### 6.2 `lib/module/staff/view/security/tab/security_requests_tab.dart` (1 error)
- Line 38: change `if (state is LeaseMovementSuccess)` → `if (state is LeaseMovementActionSuccess)`.
- In `SecurityLeaseMovementCard`, you can now also display:
  - `leaseMovement.preferredMoveInAt` (scheduled date & time)
  - `leaseMovement.vehicles` (`vehicleType` + `registrationNumber`)
  - `leaseMovement.accessCardsCount`
  - `leaseMovement.coOccupants`
  - `leaseMovement.residentPhone`

### 6.3 Other UI Enhancements (No Compile Errors, Recommended Updates)
- `lib/module/admin/lease/view/details/lease_details_screen.dart`:
  - Show the History/Stepper tab for `awaitingMoveIn` leases too (currently hides tabs only when `isDraft`, which already allows `awaitingMoveIn`! Just disable/hide the "Add Payment" FAB when `widget.lease.status == LeaseStatus.awaitingMoveIn` since payments are created only after activation).
- `lib/module/admin/resident/view/widgets/resident_card.dart`:
  - Handle `ResidentStatus.invited` subtitle (e.g. `"Invited – pending onboarding"`), and show a pill when `resident.isOnboardingReadyForReview`.
- `lib/module/resident/home/view/resident_dashboard_screen.dart`:
  - Update filter from `leaseStatus == LeaseStatus.active` to the routing logic in Section 5.1 so invited/onboarding/approved residents are guided automatically.
