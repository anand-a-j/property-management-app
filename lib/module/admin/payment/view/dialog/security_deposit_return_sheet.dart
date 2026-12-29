import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/enum/lease_move_out_status.dart';
import 'package:naseem/core/utils/lease_lifecycle_helper.dart';
import 'package:naseem/core/utils/snackbar_manager.dart';
import 'package:naseem/module/admin/lease/controller/repo/lease_move_out_repo.dart';
import 'package:naseem/module/admin/lease/model/lease_move_out.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';

Future<bool> showSecurityDepositReturnSheet(
  BuildContext context, {
  required LeaseMoveOut moveOut,
  String? titleSubtitle,
  bool isReadOnly = false,
}) async {
  final result = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.onPrimary,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
    ),
    builder: (_) => SecurityDepositReturnSheet(
      moveOut: moveOut,
      titleSubtitle: titleSubtitle,
      isReadOnly: isReadOnly,
    ),
  );
  return result == true;
}

class SecurityDepositReturnSheet extends StatefulWidget {
  const SecurityDepositReturnSheet({
    super.key,
    required this.moveOut,
    this.titleSubtitle,
    this.isReadOnly = false,
  });

  final LeaseMoveOut moveOut;
  final String? titleSubtitle;
  final bool isReadOnly;

  @override
  State<SecurityDepositReturnSheet> createState() =>
      _SecurityDepositReturnSheetState();
}

class _SecurityDepositReturnSheetState
    extends State<SecurityDepositReturnSheet> {
  final _formKey = GlobalKey<FormState>();
  final LeaseMoveOutRepo _repo = LeaseMoveOutRepo();

  late final TextEditingController _depositController;
  late final TextEditingController _deductionsController;
  late final TextEditingController _deductionsNotesController;
  late final TextEditingController _outstandingDuesController;
  late final TextEditingController _refundRefController;
  late DepositRefundStatus _refundStatus;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final mo = widget.moveOut;
    _depositController = TextEditingController(
      text: mo.securityDepositAmount.toStringAsFixed(2),
    );
    _deductionsController = TextEditingController(
      text: mo.deductionsAmount.toStringAsFixed(2),
    );
    _deductionsNotesController = TextEditingController(
      text: mo.deductionsNotes ?? '',
    );
    _outstandingDuesController = TextEditingController(
      text: mo.outstandingDuesAmount.toStringAsFixed(2),
    );
    _refundRefController = TextEditingController(
      text: mo.refundReference ?? '',
    );
    _refundStatus = mo.refundStatus;
  }

  @override
  void dispose() {
    _depositController.dispose();
    _deductionsController.dispose();
    _deductionsNotesController.dispose();
    _outstandingDuesController.dispose();
    _refundRefController.dispose();
    super.dispose();
  }

  double get _liveRefundable {
    final dep = double.tryParse(_depositController.text.trim()) ?? 0;
    final ded = double.tryParse(_deductionsController.text.trim()) ?? 0;
    final dues = double.tryParse(_outstandingDuesController.text.trim()) ?? 0;
    return LeaseLifecycleHelper.calculateRefundableDeposit(
      securityDeposit: dep,
      approvedDeductions: ded,
      outstandingDues: dues,
    );
  }

  String _fmtAmount(double amount) =>
      'AED ${NumberFormat('#,##0.##').format(amount)}';

  Future<void> _submit() async {
    if (_isSaving || widget.isReadOnly) return;
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final dep = double.tryParse(_depositController.text.trim()) ?? 0;
    final ded = double.tryParse(_deductionsController.text.trim()) ?? 0;
    final dues = double.tryParse(_outstandingDuesController.text.trim()) ?? 0;

    if (ded < 0 || dues < 0) {
      Snack.error('Deductions and outstanding dues cannot be negative.');
      return;
    }

    if (_refundStatus == DepositRefundStatus.processed &&
        _refundRefController.text.trim().isEmpty) {
      Snack.error(
        'Please enter a transaction reference when marking refund as processed.',
      );
      return;
    }

    setState(() => _isSaving = true);

    final res = await _repo.saveDepositSettlement(
      moveOutId: widget.moveOut.id,
      leaseId: widget.moveOut.leaseId,
      orgId: widget.moveOut.orgId,
      managerId: authentication.profile?.id ?? '',
      securityDepositAmount: dep,
      deductionsAmount: ded,
      deductionsNotes: _deductionsNotesController.text.trim(),
      outstandingDuesAmount: dues,
      refundStatus: _refundStatus,
      refundReference: _refundRefController.text.trim(),
      currentStatus: widget.moveOut.status,
    );

    if (!mounted) return;
    setState(() => _isSaving = false);

    if (res.hasError) {
      Snack.error(res.error ?? 'Failed to update security deposit return');
      return;
    }

    Snack.success(
      'Security deposit return updated (${_refundStatus.label})',
    );
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final mo = widget.moveOut;
    final refundable = _liveRefundable;
    final isLocked =
        widget.isReadOnly || mo.refundStatus == DepositRefundStatus.processed;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          left: AppConsts.pSide,
          right: AppConsts.pSide,
          top: AppConsts.pMedium,
          bottom: MediaQuery.of(context).viewInsets.bottom + AppConsts.pMedium,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Security Deposit Return',
                            style: context.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (widget.titleSubtitle != null &&
                              widget.titleSubtitle!.isNotEmpty)
                            Text(
                              widget.titleSubtitle!,
                              style: context.bodySmall?.copyWith(
                                color: context.secondaryContainer,
                              ),
                            ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: _isSaving
                          ? null
                          : () => Navigator.of(context).pop(false),
                      child: CircleAvatar(
                        backgroundColor: context.surface.withValues(alpha: 0.5),
                        radius: 18,
                        child: Icon(
                          Icons.close,
                          size: 18,
                          color: context.secondary,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppConsts.pMedium),

                // Inspection reference box
                if (mo.isInspectionCompleted) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppConsts.pSmall),
                    decoration: BoxDecoration(
                      color: context.surface.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(AppConsts.rSmall),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Move-Out Inspection Summary',
                          style: context.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Damage Found: ${mo.damageFound ? 'Yes' : 'No'}'
                          '  ·  All Keys Returned: ${mo.allKeysAndAccessItemsReturned ? 'Yes' : 'No'}',
                          style: context.bodySmall?.copyWith(
                            color: context.secondary,
                          ),
                        ),
                        if (mo.damageFound &&
                            (mo.damageDescription?.trim().isNotEmpty ??
                                false)) ...[
                          const SizedBox(height: 4),
                          Text(
                            'Damage Details: ${mo.damageDescription!.trim()}',
                            style: context.bodySmall?.copyWith(
                              color: context.secondaryContainer,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: AppConsts.pMedium),
                ],

                CustomTextField(
                  controller: _depositController,
                  labelText: 'Security Deposit Held (AED)',
                  hintText: '0.00',
                  readOnly: true,
                  enabled: false,
                ),
                const SizedBox(height: AppConsts.pMedium),

                CustomTextField(
                  controller: _deductionsController,
                  labelText: 'Security Deposit Deductions (AED)',
                  hintText: '0.00',
                  readOnly: isLocked,
                  textInputType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: AppConsts.pMedium),

                CustomTextField(
                  controller: _deductionsNotesController,
                  labelText: 'Deduction Notes (Optional)',
                  hintText: 'Damage repair, cleaning, missing keys, etc.',
                  readOnly: isLocked,
                  maxLines: 2,
                ),
                const SizedBox(height: AppConsts.pMedium),

                CustomTextField(
                  controller: _outstandingDuesController,
                  labelText: 'Outstanding Rent / Dues (AED)',
                  hintText: '0.00',
                  readOnly: isLocked,
                  textInputType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: AppConsts.pMedium),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppConsts.pMedium),
                  decoration: BoxDecoration(
                    color: (refundable < 0 ? context.error : context.primary)
                        .withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(AppConsts.rSmall),
                    border: Border.all(
                      color: (refundable < 0 ? context.error : context.primary)
                          .withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Refundable Amount = Deposit - Deductions - Dues',
                        style: context.bodySmall?.copyWith(
                          color: context.secondaryContainer,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        refundable >= 0
                            ? _fmtAmount(refundable)
                            : 'Balance Due from Tenant: ${_fmtAmount(refundable.abs())}',
                        style: context.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color:
                              refundable < 0 ? context.error : context.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConsts.pMedium),

                CustomDropdownField<DepositRefundStatus>(
                  initialValue: _refundStatus,
                  labelText: 'Deposit Return Status',
                  hintText: 'Select status',
                  items: DepositRefundStatus.values,
                  itemLabel: (s) => s.label,
                  enabled: !isLocked,
                  readOnly: true,
                  onChanged: isLocked
                      ? null
                      : (v) {
                          if (v != null) setState(() => _refundStatus = v);
                        },
                ),
                const SizedBox(height: AppConsts.pMedium),

                CustomTextField(
                  controller: _refundRefController,
                  labelText: 'Refund Transaction Reference',
                  hintText: 'Bank transfer / cheque reference number',
                  readOnly: isLocked,
                ),

                if (!isLocked) ...[
                  const SizedBox(height: AppConsts.pLarge),
                  CustomButton(
                    label: 'Save Deposit Return',
                    isLoading: _isSaving,
                    onPressed: _submit,
                  ),
                ],
                const SizedBox(height: AppConsts.pSmall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
