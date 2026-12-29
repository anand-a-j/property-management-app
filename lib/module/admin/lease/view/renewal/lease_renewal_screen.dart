import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/enum/lease_renewal_status.dart';
import 'package:naseem/core/enum/lease_status.dart';
import 'package:naseem/core/enum/payment_frequency.dart';
import 'package:naseem/core/utils/generate_lease_number.dart';
import 'package:naseem/core/utils/input_vaildator.dart';
import 'package:naseem/core/utils/lease_lifecycle_helper.dart';
import 'package:naseem/core/utils/snackbar_manager.dart';
import 'package:naseem/core/widgets/error_state_view.dart';
import 'package:naseem/core/widgets/reason_dialog_body.dart';
import 'package:naseem/core/widgets/status_tag.dart';
import 'package:naseem/module/admin/lease/controller/blocs/renewal/lease_renewal_bloc.dart';
import 'package:naseem/module/admin/lease/model/lease.dart';
import 'package:naseem/module/admin/lease/model/lease_lifecycle_log.dart';
import 'package:naseem/module/admin/lease/model/lease_renewal.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/module/doc_management/controller/cubit/document_cubit.dart';
import 'package:naseem/module/doc_management/controller/document_repo.dart';
import 'package:naseem/module/doc_management/view/document_picker.dart';
import 'package:naseem/module/doc_management/view/document_viewer_screen.dart';
import 'package:naseem/routes/args/lease_move_out_args.dart';
import 'package:naseem/routes/router_path.dart';

class LeaseRenewalScreen extends StatefulWidget {
  const LeaseRenewalScreen({
    super.key,
    required this.lease,
    required this.unitName,
    required this.communityName,
  });

  final Lease lease;
  final String unitName;
  final String communityName;

  @override
  State<LeaseRenewalScreen> createState() => _LeaseRenewalScreenState();
}

class _LeaseRenewalScreenState extends State<LeaseRenewalScreen> {
  final _proposalFormKey = GlobalKey<FormState>();
  final _termsFormKey = GlobalKey<FormState>();

  // Proposal form
  late final TextEditingController _proposedRentController;
  final TextEditingController _proposalNotesController =
      TextEditingController();

  // New lease terms form
  late final TextEditingController _newLeaseNumberController;
  late final TextEditingController _newRentController;
  late final TextEditingController _newDepositController;
  late final TextEditingController _newChequesController;
  final TextEditingController _newStartDateController = TextEditingController();
  final TextEditingController _newEndDateController = TextEditingController();
  final TextEditingController _newDescriptionController =
      TextEditingController();

  late final DocumentCubit _leaseDocCubit;
  String? _existingNewLeaseUrl;
  bool _isUploadingDoc = false;
  bool _activateImmediately = false;
  bool _termsPrefilled = false;

  DateTime? _newStartDate;
  DateTime? _newEndDate;
  PaymentFrequency _newFrequency = PaymentFrequency.quarterly;

  @override
  void initState() {
    super.initState();
    _leaseDocCubit = DocumentCubit(DocumentRepo());

    _proposedRentController = TextEditingController(
      text: widget.lease.annualRent.toStringAsFixed(0),
    );
    _newLeaseNumberController = TextEditingController(
      text: generateLeaseNumber(),
    );
    _newRentController = TextEditingController(
      text: widget.lease.annualRent.toStringAsFixed(0),
    );
    _newDepositController = TextEditingController(
      text: widget.lease.securityDeposit.toStringAsFixed(0),
    );
    _newChequesController = TextEditingController(
      text: widget.lease.numberOfCheques.toString(),
    );
    _newFrequency = widget.lease.paymentFrequency;

    final suggestedStart = LeaseLifecycleHelper.suggestedRenewalStartDate(
      widget.lease.endDate,
    );
    final suggestedEnd = LeaseLifecycleHelper.suggestedRenewalEndDate(
      suggestedStart,
    );
    _newStartDate = suggestedStart;
    _newEndDate = suggestedEnd;
    _newStartDateController.text = _fmtDate(suggestedStart);
    _newEndDateController.text = _fmtDate(suggestedEnd);

    _load();
  }

  void _load() {
    context.read<LeaseRenewalBloc>().add(
      LoadLeaseRenewal(leaseId: widget.lease.id),
    );
  }

  void _prefillTermsFromRenewal(LeaseRenewal renewal) {
    if (_termsPrefilled) return;
    _termsPrefilled = true;

    _newRentController.text = renewal.proposedRent.toStringAsFixed(0);
    final existing = renewal.newLease;
    if (existing != null) {
      _newLeaseNumberController.text = existing.leaseNumber;
      _newRentController.text = existing.annualRent.toStringAsFixed(0);
      _newDepositController.text = existing.securityDeposit.toStringAsFixed(0);
      _newChequesController.text = existing.numberOfCheques.toString();
      _newFrequency = existing.paymentFrequency;
      _newStartDate = existing.startDate;
      _newEndDate = existing.endDate;
      _newStartDateController.text = _fmtDate(existing.startDate);
      _newEndDateController.text = _fmtDate(existing.endDate);
      _newDescriptionController.text = existing.description ?? '';
      _existingNewLeaseUrl = existing.leaseUrl;
    }
  }

  @override
  void dispose() {
    _leaseDocCubit.close();
    _proposedRentController.dispose();
    _proposalNotesController.dispose();
    _newLeaseNumberController.dispose();
    _newRentController.dispose();
    _newDepositController.dispose();
    _newChequesController.dispose();
    _newStartDateController.dispose();
    _newEndDateController.dispose();
    _newDescriptionController.dispose();
    super.dispose();
  }

  String _fmtDate(DateTime date) => DateFormat('d MMM yyyy').format(date);

  String _fmtDateTime(DateTime date) =>
      DateFormat('d MMM yyyy, h:mm a').format(date.toLocal());

  String _fmtAmount(double amount) =>
      'AED ${NumberFormat('#,##0.##').format(amount)}';

  LeaseRenewal? _extractRenewal(LeaseRenewalState state) {
    if (state is LeaseRenewalLoaded) return state.renewal;
    if (state is LeaseRenewalActionLoading) return state.renewal;
    if (state is LeaseRenewalActionSuccess) return state.renewal;
    if (state is LeaseRenewalFailed) return state.renewal;
    return null;
  }

  List<LeaseLifecycleLog> _extractLogs(LeaseRenewalState state) {
    if (state is LeaseRenewalLoaded) return state.logs;
    if (state is LeaseRenewalActionLoading) return state.logs;
    if (state is LeaseRenewalActionSuccess) return state.logs;
    if (state is LeaseRenewalFailed) return state.logs;
    return const [];
  }

  void _sendProposal() {
    FocusScope.of(context).unfocus();
    if (!(_proposalFormKey.currentState?.validate() ?? false)) return;

    final proposed = double.tryParse(_proposedRentController.text.trim());
    if (proposed == null || proposed <= 0) {
      Snack.error('Enter a valid proposed annual rent.');
      return;
    }

    context.read<LeaseRenewalBloc>().add(
      InitiateRenewalProposal(
        leaseId: widget.lease.id,
        managerId: authentication.profile?.id ?? '',
        proposedRent: proposed,
        proposalNotes: _proposalNotesController.text.trim(),
      ),
    );
  }

  Future<void> _pickDate({required bool isStart}) async {
    final minStart = LeaseLifecycleHelper.suggestedRenewalStartDate(
      widget.lease.endDate,
    );
    final initial = isStart
        ? (_newStartDate ?? minStart)
        : (_newEndDate ??
              LeaseLifecycleHelper.suggestedRenewalEndDate(
                _newStartDate ?? minStart,
              ));

    final picked = await showDatePicker(
      context: context,
      initialDate: initial.isBefore(minStart) ? minStart : initial,
      firstDate: isStart ? minStart : (_newStartDate ?? minStart),
      lastDate: DateTime(2100),
    );

    if (picked == null || !mounted) return;

    setState(() {
      if (isStart) {
        _newStartDate = picked;
        _newStartDateController.text = _fmtDate(picked);
        if (_newEndDate == null || !_newEndDate!.isAfter(picked)) {
          _newEndDate = LeaseLifecycleHelper.suggestedRenewalEndDate(picked);
          _newEndDateController.text = _fmtDate(_newEndDate!);
        }
      } else {
        _newEndDate = picked;
        _newEndDateController.text = _fmtDate(picked);
      }
    });
  }

  Future<void> _submitNewLeaseTerms(LeaseRenewal renewal) async {
    FocusScope.of(context).unfocus();
    if (!(_termsFormKey.currentState?.validate() ?? false)) return;

    if (_newStartDate == null || _newEndDate == null) {
      Snack.error('Please select both start and end dates.');
      return;
    }

    final rent = double.tryParse(_newRentController.text.trim());
    final deposit = double.tryParse(_newDepositController.text.trim()) ?? 0;
    final cheques = int.tryParse(_newChequesController.text.trim());

    if (rent == null || rent <= 0 || cheques == null || cheques < 1) {
      Snack.error('Enter valid rent and cheque count.');
      return;
    }

    String? leaseUrl = _existingNewLeaseUrl;

    if (_leaseDocCubit.hasNewFile) {
      setState(() => _isUploadingDoc = true);
      final uploaded = await _leaseDocCubit.upload(folder: 'leases');
      if (mounted) setState(() => _isUploadingDoc = false);
      if (!mounted) return;
      if (uploaded == null) {
        Snack.error('Lease agreement upload failed.');
        return;
      }
      leaseUrl = uploaded.path;
      _existingNewLeaseUrl = leaseUrl;
      _leaseDocCubit.reset();
    }

    if (!mounted) return;

    context.read<LeaseRenewalBloc>().add(
      PrepareRenewalTerms(
        renewalId: renewal.id,
        currentLeaseId: widget.lease.id,
        managerId: authentication.profile?.id ?? '',
        leaseNumber: _newLeaseNumberController.text.trim(),
        startDate: _newStartDate!,
        endDate: _newEndDate!,
        annualRent: rent,
        securityDeposit: deposit,
        paymentFrequency: _newFrequency.value,
        numberOfCheques: cheques,
        description: _newDescriptionController.text.trim(),
        leaseUrl: leaseUrl,
      ),
    );
  }

  void _activateRenewal(LeaseRenewal renewal) {
    context.read<LeaseRenewalBloc>().add(
      ActivateRenewalLease(
        renewalId: renewal.id,
        currentLeaseId: widget.lease.id,
        managerId: authentication.profile?.id ?? '',
        activateImmediately: _activateImmediately,
      ),
    );
  }

  Future<void> _cancelRenewal(LeaseRenewal renewal) async {
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => const ReasonDialogBody(
        title: 'Cancel Renewal Process',
        cancelTitle: 'Keep',
        submitTitle: 'Cancel Renewal',
        isWarning: true,
      ),
    );
    if (reason == null || !mounted) return;

    context.read<LeaseRenewalBloc>().add(
      CancelLeaseRenewal(
        renewalId: renewal.id,
        leaseId: widget.lease.id,
        orgId: authentication.profile?.orgId ?? '',
        managerId: authentication.profile?.id ?? '',
        reason: reason,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LeaseRenewalBloc, LeaseRenewalState>(
      listener: (context, state) {
        if (state is LeaseRenewalActionSuccess) {
          Snack.success(state.message);
        } else if (state is LeaseRenewalFailed && state.renewal != null) {
          Snack.error(state.message);
        }
      },
      builder: (context, state) {
        final renewal = _extractRenewal(state);
        final logs = _extractLogs(state);
        final isActionBusy =
            state is LeaseRenewalActionLoading || _isUploadingDoc;

        if (renewal != null &&
            (renewal.status == LeaseRenewalStatus.confirmed ||
                renewal.status == LeaseRenewalStatus.termsShared)) {
          _prefillTermsFromRenewal(renewal);
        }

        return Scaffold(
          appBar: CustomAppBar(
            title: 'Lease Renewal',
            leadingOnTap: () => Navigator.of(context).pop(true),
          ),
          body: _buildBody(context, state, renewal, logs, isActionBusy),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    LeaseRenewalState state,
    LeaseRenewal? renewal,
    List<LeaseLifecycleLog> logs,
    bool isBusy,
  ) {
    if (state is LeaseRenewalLoading && renewal == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is LeaseRenewalFailed && renewal == null) {
      return ErrorStateView(message: state.message, retryOnTap: _load);
    }

    final status = renewal?.effectiveStatus;

    return RefreshIndicator(
      onRefresh: () async => _load(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppConsts.pSide),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCurrentLeaseCard(context, status),
            const SizedBox(height: AppConsts.pLarge),

            if (renewal == null)
              _buildProposalForm(context, isBusy)
            else if (status == LeaseRenewalStatus.proposalSent ||
                status == LeaseRenewalStatus.responseOverdue)
              _buildAwaitingDecisionSection(context, renewal, isBusy)
            else if (status == LeaseRenewalStatus.confirmed ||
                status == LeaseRenewalStatus.termsShared)
              _buildPrepareTermsSection(context, renewal, isBusy)
            else if (status == LeaseRenewalStatus.tenantAccepted)
              _buildActivateSection(context, renewal, isBusy)
            else if (status == LeaseRenewalStatus.completed)
              _buildCompletedSection(context, renewal)
            else if (status == LeaseRenewalStatus.movedOut)
              _buildMovedOutSection(context),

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

  Widget _buildCurrentLeaseCard(
    BuildContext context,
    LeaseRenewalStatus? renewalStatus,
  ) {
    final lease = widget.lease;
    final showWarning = lease.isWithinRenewalWindow;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConsts.pMedium),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConsts.rSmall),
        border: Border.all(
          color: showWarning ? context.error.withValues(alpha: 0.5) : context.surface,
        ),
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
              if (renewalStatus != null)
                StatusTag(
                  status: renewalStatus.label,
                  color: renewalStatus.color,
                ),
            ],
          ),
          const SizedBox(height: AppConsts.pMicro),
          Text(
            'Resident: ${lease.resident?.name ?? '-'} · ${lease.leaseNumber}',
            style: context.bodySmall?.copyWith(
              color: context.secondaryContainer,
            ),
          ),
          const SizedBox(height: AppConsts.pSmall),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Current Rent: ${_fmtAmount(lease.annualRent)}',
                style: context.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Expires ${_fmtDate(lease.endDate)}',
                style: context.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: showWarning ? context.error : context.secondary,
                ),
              ),
            ],
          ),
          if (showWarning) ...[
            const SizedBox(height: AppConsts.pMicro),
            Text(
              LeaseLifecycleHelper.expiryWarningText(lease.endDate),
              style: context.bodySmall?.copyWith(
                color: context.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildProposalForm(BuildContext context, bool isBusy) {
    final deadline = LeaseLifecycleHelper.confirmationDeadline(
      widget.lease.endDate,
    );

    return Form(
      key: _proposalFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Send Renewal Proposal (90-Day Notice)',
            style: context.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppConsts.pMicro),
          Text(
            'Propose the new rent. Tenant confirmation deadline is ${_fmtDate(deadline)} (60 days before expiry).',
            style: context.bodySmall?.copyWith(
              color: context.secondaryContainer,
            ),
          ),
          const SizedBox(height: AppConsts.pMedium),

          CustomTextField(
            controller: _proposedRentController,
            labelText: 'Proposed Annual Rent (AED)',
            hintText: 'Enter proposed annual rent',
            textInputType: const TextInputType.numberWithOptions(decimal: true),
            validator: (v) {
              final req = InputVaildator.required(v);
              if (req != null) return req;
              final parsed = double.tryParse(v!.trim());
              if (parsed == null || parsed <= 0) {
                return 'Enter a valid amount';
              }
              return null;
            },
          ),
          const SizedBox(height: AppConsts.pMedium),

          CustomTextField(
            controller: _proposalNotesController,
            labelText: 'Message / Notes to Resident (Optional)',
            hintText: 'Any terms or remarks for the renewal proposal',
            maxLines: 3,
          ),
          const SizedBox(height: AppConsts.pLarge),

          CustomButton(
            label: 'Send Renewal Proposal',
            isLoading: isBusy,
            onPressed: _sendProposal,
          ),
        ],
      ),
    );
  }

  Widget _buildAwaitingDecisionSection(
    BuildContext context,
    LeaseRenewal renewal,
    bool isBusy,
  ) {
    final isOverdue = renewal.isResponseOverdue;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isOverdue)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: AppConsts.pMedium),
            padding: const EdgeInsets.all(AppConsts.pMedium),
            decoration: BoxDecoration(
              color: context.error.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppConsts.rSmall),
              border: Border.all(color: context.error.withValues(alpha: 0.4)),
            ),
            child: Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: context.error),
                const SizedBox(width: AppConsts.pSmall),
                Expanded(
                  child: Text(
                    'Tenant response is overdue (deadline was ${_fmtDate(renewal.confirmationDeadline)}). Follow up manually — renewal or move-out is never auto-assumed.',
                    style: context.bodySmall?.copyWith(color: context.error),
                  ),
                ),
              ],
            ),
          ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppConsts.pMedium),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConsts.rSmall),
            border: Border.all(color: context.surface),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Proposal Sent to Tenant',
                style: context.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: AppConsts.pSmall),
              _kvRow(
                context,
                'Proposed Rent',
                _fmtAmount(renewal.proposedRent),
              ),
              _kvRow(
                context,
                'Sent On',
                _fmtDateTime(renewal.proposalSentAt),
              ),
              _kvRow(
                context,
                'Confirmation Deadline',
                _fmtDate(renewal.confirmationDeadline),
                valueColor: isOverdue ? context.error : null,
              ),
              if (renewal.proposalNotes != null &&
                  renewal.proposalNotes!.isNotEmpty)
                _kvRow(context, 'Notes', renewal.proposalNotes!),
            ],
          ),
        ),
        const SizedBox(height: AppConsts.pMedium),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: isBusy ? null : () => _cancelRenewal(renewal),
            style: OutlinedButton.styleFrom(
              foregroundColor: context.error,
              side: BorderSide(color: context.error),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConsts.rSmall),
              ),
            ),
            child: const Text('Cancel Proposal'),
          ),
        ),
      ],
    );
  }

  Widget _buildPrepareTermsSection(
    BuildContext context,
    LeaseRenewal renewal,
    bool isBusy,
  ) {
    final alreadyShared = renewal.status == LeaseRenewalStatus.termsShared;

    return Form(
      key: _termsFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: AppConsts.pMedium),
            padding: const EdgeInsets.all(AppConsts.pSmall),
            decoration: BoxDecoration(
              color: context.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppConsts.rMacro),
            ),
            child: Text(
              alreadyShared
                  ? 'New lease terms have been shared. Waiting for tenant acceptance & cheque submission (you can still update terms below).'
                  : 'Tenant confirmed renewal! Prepare the new consecutive lease terms below. The existing lease remains active until ${_fmtDate(widget.lease.endDate)}.',
              style: context.bodySmall?.copyWith(color: context.secondary),
            ),
          ),

          Text(
            'New Renewal Lease Terms',
            style: context.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppConsts.pMedium),

          CustomTextField(
            controller: _newLeaseNumberController,
            labelText: 'New Lease Number',
            hintText: 'Auto-generated lease number',
            readOnly: true,
            validator: (v) => InputVaildator.required(v),
          ),
          const SizedBox(height: AppConsts.pMedium),

          CustomTextField(
            controller: _newStartDateController,
            labelText: 'New Lease Start Date',
            hintText: 'Select start date',
            readOnly: true,
            suffixIcon: const Icon(Icons.calendar_month_outlined),
            onTap: () => _pickDate(isStart: true),
            validator: (v) => InputVaildator.required(v),
          ),
          const SizedBox(height: AppConsts.pMedium),

          CustomTextField(
            controller: _newEndDateController,
            labelText: 'New Lease Expiry Date',
            hintText: 'Select end date',
            readOnly: true,
            suffixIcon: const Icon(Icons.calendar_month_outlined),
            onTap: () => _pickDate(isStart: false),
            validator: (v) => InputVaildator.required(v),
          ),
          const SizedBox(height: AppConsts.pMedium),

          CustomTextField(
            controller: _newRentController,
            labelText: 'New Annual Rent (AED)',
            hintText: 'Enter annual rent',
            textInputType: const TextInputType.numberWithOptions(decimal: true),
            validator: (v) => InputVaildator.required(v),
          ),
          const SizedBox(height: AppConsts.pMedium),

          CustomTextField(
            controller: _newDepositController,
            labelText: 'Security Deposit (AED)',
            hintText: 'Enter security deposit',
            textInputType: const TextInputType.numberWithOptions(decimal: true),
          ),
          const SizedBox(height: AppConsts.pMedium),

          CustomDropdownField<PaymentFrequency>(
            initialValue: _newFrequency,
            labelText: 'Payment Frequency',
            hintText: 'Select frequency',
            items: PaymentFrequency.values,
            itemLabel: (e) => e.label,
            onChanged: (v) {
              if (v != null) setState(() => _newFrequency = v);
            },
          ),
          const SizedBox(height: AppConsts.pMedium),

          CustomTextField(
            controller: _newChequesController,
            labelText: 'Number of Cheques',
            hintText: 'e.g. 4',
            textInputType: TextInputType.number,
            validator: (v) => InputVaildator.numberOfCheques(
              value: v,
              paymentFrequency: _newFrequency,
            ),
          ),
          const SizedBox(height: AppConsts.pMedium),

          CustomTextField(
            controller: _newDescriptionController,
            labelText: 'Applicable Terms & Notes',
            hintText: 'Enter renewal terms and conditions',
            maxLines: 3,
          ),
          const SizedBox(height: AppConsts.pMedium),

          DocumentPicker(
            label: 'New Lease Agreement Document',
            cubit: _leaseDocCubit,
            existingPath: _existingNewLeaseUrl,
            onExistingRemoved: () {
              setState(() => _existingNewLeaseUrl = null);
            },
          ),
          const SizedBox(height: AppConsts.pLarge),

          CustomButton(
            label: alreadyShared
                ? 'Update Renewal Terms'
                : 'Share Terms with Tenant',
            isLoading: isBusy,
            onPressed: () => _submitNewLeaseTerms(renewal),
          ),
        ],
      ),
    );
  }

  Widget _buildActivateSection(
    BuildContext context,
    LeaseRenewal renewal,
    bool isBusy,
  ) {
    final newLease = renewal.newLease;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppConsts.pMedium),
          decoration: BoxDecoration(
            color: Colors.green.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(AppConsts.rSmall),
            border: Border.all(color: Colors.green.withValues(alpha: 0.4)),
          ),
          child: Row(
            children: [
              const Icon(Icons.check_circle_outline, color: Colors.green),
              const SizedBox(width: AppConsts.pSmall),
              Expanded(
                child: Text(
                  'Tenant has accepted the new lease terms, payment schedule, and submitted renewal cheque details.',
                  style: context.bodySmall?.copyWith(color: context.secondary),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppConsts.pMedium),

        if (newLease != null)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppConsts.pMedium),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppConsts.rSmall),
              border: Border.all(color: context.surface),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'New Lease & Cheque Verification',
                  style: context.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppConsts.pSmall),
                _kvRow(context, 'New Lease #', newLease.leaseNumber),
                _kvRow(
                  context,
                  'New Period',
                  '${_fmtDate(newLease.startDate)} – ${_fmtDate(newLease.endDate)}',
                ),
                _kvRow(
                  context,
                  'Annual Rent',
                  _fmtAmount(newLease.annualRent),
                ),
                _kvRow(
                  context,
                  'Cheque #',
                  renewal.chequeNumber ?? '-',
                ),
                _kvRow(
                  context,
                  'Bank',
                  renewal.chequeBankName ?? '-',
                ),
                if (renewal.chequeDate != null)
                  _kvRow(context, 'Cheque Date', _fmtDate(renewal.chequeDate!)),
                if (renewal.chequeAmount != null)
                  _kvRow(
                    context,
                    'Cheque Amount',
                    _fmtAmount(renewal.chequeAmount!),
                  ),
                if (renewal.chequeCopyPath != null &&
                    renewal.chequeCopyPath!.isNotEmpty) ...[
                  const SizedBox(height: AppConsts.pSmall),
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DocumentViewerScreen(
                            path: renewal.chequeCopyPath!,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.visibility_outlined),
                    label: const Text('View Cheque Copy'),
                  ),
                ],
              ],
            ),
          ),

        const SizedBox(height: AppConsts.pSmall),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _activateImmediately,
          activeThumbColor: context.primary,
          onChanged: (v) => setState(() => _activateImmediately = v),
          title: Text(
            'Activate immediately (demo / early handover)',
            style: context.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
          subtitle: Text(
            _activateImmediately
                ? 'Marks current lease expired now and sets new lease Active immediately.'
                : 'Keeps current lease active until ${_fmtDate(widget.lease.endDate)} and schedules new lease to auto-activate on start date.',
            style: context.bodySmall?.copyWith(
              color: context.secondaryContainer,
            ),
          ),
        ),
        const SizedBox(height: AppConsts.pMedium),

        CustomButton(
          label: _activateImmediately
              ? 'Activate Renewal Now'
              : 'Approve & Schedule Renewal',
          isLoading: isBusy,
          onPressed: () => _activateRenewal(renewal),
        ),
      ],
    );
  }

  Widget _buildCompletedSection(BuildContext context, LeaseRenewal renewal) {
    final newLease = renewal.newLease;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConsts.pMedium),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppConsts.rSmall),
        border: Border.all(color: Colors.green.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Renewal Completed',
            style: context.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.green.shade800,
            ),
          ),
          const SizedBox(height: AppConsts.pSmall),
          if (newLease != null) ...[
            _kvRow(context, 'New Lease #', newLease.leaseNumber),
            _kvRow(context, 'New Lease Status', newLease.status.label),
            _kvRow(
              context,
              'Period',
              '${_fmtDate(newLease.startDate)} – ${_fmtDate(newLease.endDate)}',
            ),
            _kvRow(context, 'Annual Rent', _fmtAmount(newLease.annualRent)),
          ],
          if (renewal.completedAt != null)
            _kvRow(context, 'Completed On', _fmtDateTime(renewal.completedAt!)),
        ],
      ),
    );
  }

  Widget _buildMovedOutSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConsts.pMedium),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConsts.rSmall),
        border: Border.all(color: Colors.deepOrange.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Resident Chose to Move Out',
            style: context.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.deepOrange,
            ),
          ),
          const SizedBox(height: AppConsts.pSmall),
          Text(
            'Proceed to Move-Out Management to schedule property inspection, settle the security deposit, and close the lease.',
            style: context.bodySmall?.copyWith(
              color: context.secondaryContainer,
            ),
          ),
          const SizedBox(height: AppConsts.pMedium),
          CustomButton(
            label: 'Open Move-Out Management',
            onPressed: () {
              context.push(
                RouterPath.leaseMoveOut,
                extra: LeaseMoveOutArgs(
                  lease: widget.lease,
                  unitName: widget.unitName,
                  communityName: widget.communityName,
                ),
              );
            },
          ),
        ],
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

  Widget _kvRow(
    BuildContext context,
    String label,
    String value, {
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: context.bodySmall?.copyWith(
                color: context.secondaryContainer,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: context.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: valueColor ?? context.secondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
