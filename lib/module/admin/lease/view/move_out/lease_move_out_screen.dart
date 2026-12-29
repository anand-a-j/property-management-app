import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/enum/lease_move_out_status.dart';
import 'package:naseem/core/utils/input_vaildator.dart';
import 'package:naseem/core/utils/snackbar_manager.dart';
import 'package:naseem/core/widgets/error_state_view.dart';
import 'package:naseem/core/widgets/status_tag.dart';
import 'package:naseem/module/admin/lease/controller/blocs/move_out/lease_move_out_bloc.dart';
import 'package:naseem/module/admin/lease/model/lease.dart';
import 'package:naseem/module/admin/lease/model/lease_lifecycle_log.dart';
import 'package:naseem/module/admin/lease/model/lease_move_out.dart';
import 'package:naseem/module/admin/payment/view/dialog/security_deposit_return_sheet.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/module/doc_management/controller/cubit/document_cubit.dart';
import 'package:naseem/module/doc_management/controller/document_repo.dart';
import 'package:naseem/module/doc_management/view/document_picker.dart';
import 'package:naseem/module/doc_management/view/document_viewer_screen.dart';

class LeaseMoveOutScreen extends StatefulWidget {
  const LeaseMoveOutScreen({
    super.key,
    required this.lease,
    required this.unitName,
    required this.communityName,
  });

  final Lease lease;
  final String unitName;
  final String communityName;

  @override
  State<LeaseMoveOutScreen> createState() => _LeaseMoveOutScreenState();
}

class _LeaseMoveOutScreenState extends State<LeaseMoveOutScreen> {
  final _inspectionFormKey = GlobalKey<FormState>();

  // Step 1: Initiate
  final TextEditingController _reasonController = TextEditingController();

  // Step 2: Simplified Move-Out Inspection (MVP)
  final TextEditingController _inspectionDateController =
      TextEditingController();
  final TextEditingController _inspectorNameController =
      TextEditingController();
  final TextEditingController _damageDescriptionController =
      TextEditingController();
  bool _damageFound = false;
  bool _allKeysAndAccessItemsReturned = false;

  late final DocumentCubit _reportCubit;
  late final DocumentCubit _photoCubit;
  DateTime? _inspectionDate;
  String? _existingReportPath;
  List<String> _photoPaths = [];

  bool _isUploading = false;
  bool _prefilled = false;

  @override
  void initState() {
    super.initState();
    final docRepo = DocumentRepo();
    _reportCubit = DocumentCubit(docRepo);
    _photoCubit = DocumentCubit(docRepo);
    _load();
  }

  void _load() {
    context.read<LeaseMoveOutBloc>().add(
      LoadLeaseMoveOut(leaseId: widget.lease.id),
    );
  }

  void _prefillFromMoveOut(LeaseMoveOut mo) {
    if (_prefilled) return;
    _prefilled = true;

    _inspectionDate = mo.inspectionDate ?? DateTime.now();
    _inspectionDateController.text = _fmtDateTime(_inspectionDate!);
    _inspectorNameController.text =
        mo.inspectorName ?? (authentication.profile?.name ?? '');
    _damageFound = mo.damageFound;
    _damageDescriptionController.text =
        mo.damageDescription ?? mo.inspectionNotes ?? '';
    _allKeysAndAccessItemsReturned = mo.allKeysAndAccessItemsReturned;
    _existingReportPath = mo.inspectionReportPath;
    _photoPaths = [...mo.inspectionPhotoPaths];
  }

  @override
  void dispose() {
    _reportCubit.close();
    _photoCubit.close();
    _reasonController.dispose();
    _inspectionDateController.dispose();
    _inspectorNameController.dispose();
    _damageDescriptionController.dispose();
    super.dispose();
  }

  String _fmtDate(DateTime date) => DateFormat('d MMM yyyy').format(date);

  String _fmtDateTime(DateTime date) =>
      DateFormat('d MMM yyyy, h:mm a').format(date.toLocal());

  String _fmtAmount(double amount) =>
      'AED ${NumberFormat('#,##0.##').format(amount)}';

  LeaseMoveOut? _extractMoveOut(LeaseMoveOutState state) {
    if (state is LeaseMoveOutLoaded) return state.moveOut;
    if (state is LeaseMoveOutActionLoading) return state.moveOut;
    if (state is LeaseMoveOutActionSuccess) return state.moveOut;
    if (state is LeaseMoveOutFailed) return state.moveOut;
    return null;
  }

  List<LeaseLifecycleLog> _extractLogs(LeaseMoveOutState state) {
    if (state is LeaseMoveOutLoaded) return state.logs;
    if (state is LeaseMoveOutActionLoading) return state.logs;
    if (state is LeaseMoveOutActionSuccess) return state.logs;
    if (state is LeaseMoveOutFailed) return state.logs;
    return const [];
  }

  void _initiateMoveOut() {
    FocusScope.of(context).unfocus();
    context.read<LeaseMoveOutBloc>().add(
      InitiateLeaseMoveOut(
        leaseId: widget.lease.id,
        actorId: authentication.profile?.id ?? '',
        reason: _reasonController.text.trim(),
      ),
    );
  }

  Future<void> _pickInspectionDateTime() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _inspectionDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 2),
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: _inspectionDate != null
          ? TimeOfDay.fromDateTime(_inspectionDate!)
          : const TimeOfDay(hour: 10, minute: 0),
    );
    if (time == null || !mounted) return;

    final combined = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    setState(() {
      _inspectionDate = combined;
      _inspectionDateController.text = _fmtDateTime(combined);
    });
  }

  Future<void> _uploadAndAddDamagePhoto() async {
    if (!_photoCubit.hasNewFile) {
      Snack.info('Select a supporting photo/document first.');
      return;
    }

    setState(() => _isUploading = true);
    final uploaded = await _photoCubit.upload(
      folder: 'move_outs/${widget.lease.id}/photos',
    );
    if (mounted) setState(() => _isUploading = false);
    if (!mounted) return;

    if (uploaded == null) {
      Snack.error('Failed to upload photo.');
      return;
    }

    setState(() {
      _photoPaths = [..._photoPaths, uploaded.path];
    });
    _photoCubit.reset();
    Snack.success('Supporting photo attached');
  }

  Future<void> _saveInspection(LeaseMoveOut moveOut) async {
    FocusScope.of(context).unfocus();
    if (!(_inspectionFormKey.currentState?.validate() ?? false)) return;

    if (_inspectionDate == null) {
      Snack.error('Please select the inspection date and time.');
      return;
    }

    String? reportPath = _existingReportPath;
    if (_reportCubit.hasNewFile) {
      setState(() => _isUploading = true);
      final uploaded = await _reportCubit.upload(
        folder: 'move_outs/${widget.lease.id}/reports',
      );
      if (mounted) setState(() => _isUploading = false);
      if (!mounted) return;
      if (uploaded == null) {
        Snack.error('Inspection report upload failed.');
        return;
      }
      reportPath = uploaded.path;
      _existingReportPath = reportPath;
      _reportCubit.reset();
    }

    if (!mounted) return;

    context.read<LeaseMoveOutBloc>().add(
      SaveMoveOutInspection(
        moveOutId: moveOut.id,
        leaseId: widget.lease.id,
        orgId: authentication.profile?.orgId ?? '',
        managerId: authentication.profile?.id ?? '',
        inspectionDate: _inspectionDate!,
        inspectorName: _inspectorNameController.text.trim(),
        damageFound: _damageFound,
        damageDescription: _damageFound
            ? _damageDescriptionController.text.trim()
            : null,
        allKeysAndAccessItemsReturned: _allKeysAndAccessItemsReturned,
        inspectionReportPath: reportPath,
        inspectionPhotoPaths: _photoPaths,
        markCompleted: true,
      ),
    );
  }

  void _confirmApproveAndTerminate(LeaseMoveOut moveOut) {
    CustomDialog.confirmationDialog(
      context: context,
      title: 'Approve Move-Out & Terminate Lease',
      subTitle:
          'Inspection is complete. Confirming will approve move-out, terminate/close lease ${widget.lease.leaseNumber}, and release ${widget.unitName} as vacant. Security deposit return can be processed separately under Payments.',
      cancelTitle: 'Cancel',
      sumbitTitle: 'Approve & Terminate',
      isWarning: true,
      cancelOnTap: () => Navigator.pop(context),
      sumbitOnTap: () {
        Navigator.pop(context);
        context.read<LeaseMoveOutBloc>().add(
          CompleteMoveOutAndClose(
            moveOutId: moveOut.id,
            leaseId: widget.lease.id,
            managerId: authentication.profile?.id ?? '',
          ),
        );
      },
    );
  }

  Future<void> _openDepositReturnSheet(LeaseMoveOut moveOut) async {
    final updated = await showSecurityDepositReturnSheet(
      context,
      moveOut: moveOut,
      titleSubtitle:
          '${widget.lease.leaseNumber} · ${widget.unitName} (${widget.communityName})',
    );
    if (updated && mounted) {
      _prefilled = false;
      _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LeaseMoveOutBloc, LeaseMoveOutState>(
      listener: (context, state) {
        if (state is LeaseMoveOutActionSuccess) {
          Snack.success(state.message);
          _prefilled = false;
        } else if (state is LeaseMoveOutFailed && state.moveOut != null) {
          Snack.error(state.message);
        }
      },
      builder: (context, state) {
        final moveOut = _extractMoveOut(state);
        final logs = _extractLogs(state);
        final isBusy = state is LeaseMoveOutActionLoading || _isUploading;

        if (moveOut != null) {
          _prefillFromMoveOut(moveOut);
        }

        return Scaffold(
          appBar: CustomAppBar(
            title: 'Move-Out Management',
            leadingOnTap: () => Navigator.of(context).pop(true),
          ),
          body: _buildBody(context, state, moveOut, logs, isBusy),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    LeaseMoveOutState state,
    LeaseMoveOut? moveOut,
    List<LeaseLifecycleLog> logs,
    bool isBusy,
  ) {
    if (state is LeaseMoveOutLoading && moveOut == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is LeaseMoveOutFailed && moveOut == null) {
      return ErrorStateView(message: state.message, retryOnTap: _load);
    }

    final isClosed = moveOut?.status == LeaseMoveOutStatus.completed;

    return RefreshIndicator(
      onRefresh: () async {
        _prefilled = false;
        _load();
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppConsts.pSide),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderCard(context, moveOut),
            const SizedBox(height: AppConsts.pLarge),

            if (moveOut == null)
              _buildInitiateSection(context, isBusy)
            else ...[
              _buildInspectionSection(context, moveOut, isBusy, isClosed),
              const SizedBox(height: AppConsts.pLarge),

              // Step 3: Approve Move-Out & Terminate Lease (only after inspection)
              _buildApprovalAndTerminationSection(
                context,
                moveOut,
                isBusy,
                isClosed,
              ),

              // Security Deposit Return link card (handled on Payment side)
              if (moveOut.isInspectionCompleted &&
                  moveOut.securityDepositAmount > 0) ...[
                const SizedBox(height: AppConsts.pLarge),
                _buildDepositReturnSummaryCard(context, moveOut),
              ],
            ],

            if (logs.isNotEmpty) ...[
              const SizedBox(height: AppConsts.pLarge),
              _buildAuditHistory(context, logs),
            ],
            const SizedBox(height: AppConsts.pLarge),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard(BuildContext context, LeaseMoveOut? moveOut) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConsts.pMedium),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConsts.rSmall),
        border: Border.all(color: context.surface),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${widget.communityName} · ${widget.unitName}',
                  style: context.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (moveOut != null)
                StatusTag(
                  status: moveOut.status.label,
                  color: moveOut.status.color,
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Resident: ${widget.lease.resident?.name ?? '-'} · ${widget.lease.leaseNumber}',
            style: context.bodySmall?.copyWith(
              color: context.secondaryContainer,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Expiry: ${_fmtDate(widget.lease.endDate)} · Deposit: ${_fmtAmount(widget.lease.securityDeposit)}',
            style: context.bodySmall?.copyWith(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildInitiateSection(BuildContext context, bool isBusy) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Step 1: Initiate Move-Out',
          style: context.titleSmall?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: AppConsts.pMicro),
        Text(
          'Initiate move-out to conduct the move-out inspection before manager approval and lease termination.',
          style: context.bodySmall?.copyWith(
            color: context.secondaryContainer,
          ),
        ),
        const SizedBox(height: AppConsts.pMedium),
        CustomTextField(
          controller: _reasonController,
          labelText: 'Move-Out Reason / Notes (Optional)',
          hintText: 'e.g. Tenant relocating at lease expiry',
          maxLines: 3,
        ),
        const SizedBox(height: AppConsts.pLarge),
        CustomButton(
          label: 'Initiate Move-Out',
          isLoading: isBusy,
          onPressed: _initiateMoveOut,
        ),
      ],
    );
  }

  Widget _buildInspectionSection(
    BuildContext context,
    LeaseMoveOut moveOut,
    bool isBusy,
    bool isClosed,
  ) {
    return Form(
      key: _inspectionFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Step 2: Move-Out Inspection',
                  style: context.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (moveOut.isInspectionCompleted)
                const Icon(Icons.check_circle, color: Colors.green, size: 20),
            ],
          ),
          const SizedBox(height: AppConsts.pMedium),

          CustomTextField(
            controller: _inspectionDateController,
            labelText: 'Inspection Date & Time',
            hintText: 'Select inspection date & time',
            readOnly: true,
            suffixIcon: const Icon(Icons.calendar_month_outlined),
            onTap: isClosed ? null : _pickInspectionDateTime,
            validator: (v) => InputVaildator.required(v),
          ),
          const SizedBox(height: AppConsts.pMedium),

          CustomTextField(
            controller: _inspectorNameController,
            labelText: 'Assigned Inspector',
            hintText: 'Enter inspector name',
            readOnly: isClosed,
            validator: (v) => InputVaildator.required(v),
          ),
          const SizedBox(height: AppConsts.pLarge),

          // Damage & Maintenance (MVP Simplified)
          Text(
            'Damage & Maintenance',
            style: context.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppConsts.pMicro),
          Text(
            'Any applicable security deposit deduction is handled separately during security deposit return processing.',
            style: context.bodySmall?.copyWith(
              color: context.secondaryContainer,
            ),
          ),
          const SizedBox(height: AppConsts.pSmall),
          Text(
            'Damage Found',
            style: context.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: AppConsts.pSmall),
          Row(
            children: [
              Expanded(
                child: _yesNoChip(
                  context,
                  label: 'Yes',
                  selected: _damageFound,
                  enabled: !isClosed,
                  onTap: () => setState(() => _damageFound = true),
                ),
              ),
              const SizedBox(width: AppConsts.pMedium),
              Expanded(
                child: _yesNoChip(
                  context,
                  label: 'No',
                  selected: !_damageFound,
                  enabled: !isClosed,
                  onTap: () => setState(() => _damageFound = false),
                ),
              ),
            ],
          ),
          if (_damageFound) ...[
            const SizedBox(height: AppConsts.pMedium),
            CustomTextField(
              controller: _damageDescriptionController,
              labelText: 'Damage Description (Optional)',
              hintText: 'Describe observed damages',
              readOnly: isClosed,
              maxLines: 3,
            ),
          ],

          const SizedBox(height: AppConsts.pLarge),

          // Key & Access Handover (MVP Simplified)
          Text(
            'Key & Access Handover',
            style: context.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppConsts.pSmall),
          Text(
            'All Keys & Access Items Returned',
            style: context.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: AppConsts.pSmall),
          Row(
            children: [
              Expanded(
                child: _yesNoChip(
                  context,
                  label: 'Yes',
                  selected: _allKeysAndAccessItemsReturned,
                  enabled: !isClosed,
                  onTap: () =>
                      setState(() => _allKeysAndAccessItemsReturned = true),
                ),
              ),
              const SizedBox(width: AppConsts.pMedium),
              Expanded(
                child: _yesNoChip(
                  context,
                  label: 'No',
                  selected: !_allKeysAndAccessItemsReturned,
                  enabled: !isClosed,
                  onTap: () =>
                      setState(() => _allKeysAndAccessItemsReturned = false),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppConsts.pLarge),

          DocumentPicker(
            label: 'Inspection Report (Optional)',
            cubit: _reportCubit,
            existingPath: _existingReportPath,
            readOnly: isClosed,
            onExistingRemoved: () => setState(() => _existingReportPath = null),
          ),
          const SizedBox(height: AppConsts.pMedium),

          Text(
            'Supporting Photos (${_photoPaths.length})',
            style: context.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: AppConsts.pSmall),

          for (var i = 0; i < _photoPaths.length; i++)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppConsts.rSmall),
                border: Border.all(color: context.surface),
              ),
              child: Row(
                children: [
                  Icon(Icons.photo_outlined, size: 20, color: context.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _photoPaths[i].split('/').last,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.bodySmall,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.visibility_outlined, size: 20),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DocumentViewerScreen(path: _photoPaths[i]),
                        ),
                      );
                    },
                  ),
                  if (!isClosed)
                    IconButton(
                      icon: Icon(
                        Icons.delete_outline,
                        size: 20,
                        color: context.error,
                      ),
                      onPressed: () =>
                          setState(() => _photoPaths.removeAt(i)),
                    ),
                ],
              ),
            ),

          if (!isClosed) ...[
            DocumentPicker(
              cubit: _photoCubit,
              label: 'Add Supporting Photo',
            ),
            const SizedBox(height: AppConsts.pSmall),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: isBusy ? null : _uploadAndAddDamagePhoto,
                icon: const Icon(Icons.cloud_upload_outlined),
                label: const Text('Attach Selected Photo'),
              ),
            ),
            const SizedBox(height: AppConsts.pMedium),
            CustomButton(
              label: moveOut.isInspectionCompleted
                  ? 'Update Inspection'
                  : 'Complete Inspection',
              isLoading: isBusy,
              onPressed: () => _saveInspection(moveOut),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildApprovalAndTerminationSection(
    BuildContext context,
    LeaseMoveOut moveOut,
    bool isBusy,
    bool isClosed,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Step 3: Manager Move-Out Approval & Lease Termination',
                style: context.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (isClosed)
              const Icon(Icons.check_circle, color: Colors.green, size: 20),
          ],
        ),
        const SizedBox(height: AppConsts.pSmall),
        if (isClosed)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppConsts.pMedium),
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppConsts.rSmall),
              border: Border.all(
                color: Colors.green.withValues(alpha: 0.4),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle_outline, color: Colors.green),
                const SizedBox(width: AppConsts.pSmall),
                Expanded(
                  child: Text(
                    'Move-out approved on ${moveOut.closedAt != null ? _fmtDateTime(moveOut.closedAt!) : '-'}. Lease has been closed and unit released as vacant.',
                    style: context.bodySmall?.copyWith(
                      color: context.secondary,
                    ),
                  ),
                ),
              ],
            ),
          )
        else if (!moveOut.isInspectionCompleted)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppConsts.pMedium),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppConsts.rSmall),
              border: Border.all(color: Colors.orange.withValues(alpha: 0.35)),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: Colors.orange),
                const SizedBox(width: AppConsts.pSmall),
                Expanded(
                  child: Text(
                    'Complete the Move-Out Inspection above before approving move-out and terminating the lease.',
                    style: context.bodySmall?.copyWith(
                      color: context.secondary,
                    ),
                  ),
                ),
              ],
            ),
          )
        else ...[
          Text(
            'Move-out inspection is complete. You can now approve the move-out and terminate the lease.',
            style: context.bodySmall?.copyWith(
              color: context.secondaryContainer,
            ),
          ),
          const SizedBox(height: AppConsts.pMedium),
          CustomButton(
            label: 'Approve Move-Out & Terminate Lease',
            isLoading: isBusy,
            onPressed: () => _confirmApproveAndTerminate(moveOut),
          ),
        ],
      ],
    );
  }

  Widget _buildDepositReturnSummaryCard(
    BuildContext context,
    LeaseMoveOut moveOut,
  ) {
    final refundable = moveOut.computedRefundable;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConsts.pMedium),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConsts.rSmall),
        border: Border.all(color: context.surface),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Security Deposit Return (Payments)',
                  style: context.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              StatusTag(
                status: moveOut.refundStatus.label,
                color: moveOut.refundStatus == DepositRefundStatus.processed
                    ? Colors.green
                    : moveOut.refundStatus == DepositRefundStatus.approved
                    ? Colors.blue
                    : Colors.orange,
              ),
            ],
          ),
          const SizedBox(height: AppConsts.pSmall),
          Text(
            'Deposit Held: ${_fmtAmount(moveOut.securityDepositAmount)}'
            ' · Deductions: ${_fmtAmount(moveOut.deductionsAmount)}'
            ' · Dues: ${_fmtAmount(moveOut.outstandingDuesAmount)}',
            style: context.bodySmall?.copyWith(
              color: context.secondaryContainer,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            refundable >= 0
                ? 'Refundable Amount: ${_fmtAmount(refundable)}'
                : 'Balance Due from Tenant: ${_fmtAmount(refundable.abs())}',
            style: context.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: refundable < 0 ? context.error : context.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Handled separately on the Payments → Deposit Returns tab.',
            style: context.bodySmall?.copyWith(
              color: context.secondaryContainer,
            ),
          ),
          const SizedBox(height: AppConsts.pMedium),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _openDepositReturnSheet(moveOut),
              style: OutlinedButton.styleFrom(
                foregroundColor: context.primary,
                side: BorderSide(color: context.primary),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppConsts.rSmall),
                ),
              ),
              icon: const Icon(Icons.account_balance_wallet_outlined, size: 18),
              label: Text(
                moveOut.refundStatus == DepositRefundStatus.processed
                    ? 'View Security Deposit Return'
                    : 'Process Security Deposit Return',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _yesNoChip(
    BuildContext context, {
    required String label,
    required bool selected,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(AppConsts.rSmall),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? context.primary.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppConsts.rSmall),
          border: Border.all(
            color: selected ? context.primary : context.surface,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: context.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: selected ? context.primary : context.secondary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAuditHistory(BuildContext context, List<LeaseLifecycleLog> logs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Activity & Audit History',
          style: context.titleSmall?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: AppConsts.pSmall),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppConsts.pMedium),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConsts.rSmall),
            border: Border.all(color: context.surface),
          ),
          child: Column(
            children: [
              for (var i = 0; i < logs.length; i++) ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.history, size: 16, color: context.primary),
                    const SizedBox(width: AppConsts.pSmall),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            logs[i].displayTitle,
                            style: context.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            _fmtDateTime(logs[i].createdAt),
                            style: context.bodySmall?.copyWith(
                              color: context.secondaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (i != logs.length - 1) const Divider(height: 16),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
