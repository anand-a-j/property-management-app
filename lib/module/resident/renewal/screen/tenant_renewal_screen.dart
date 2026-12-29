import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/enum/lease_renewal_status.dart';
import 'package:naseem/core/enum/payment_frequency.dart';
import 'package:naseem/core/utils/input_vaildator.dart';
import 'package:naseem/core/utils/payment_schedule_preview.dart';
import 'package:naseem/core/utils/snackbar_manager.dart';
import 'package:naseem/core/widgets/error_state_view.dart';
import 'package:naseem/core/widgets/reason_dialog_body.dart';
import 'package:naseem/core/widgets/status_tag.dart';
import 'package:naseem/module/admin/lease/controller/blocs/renewal/lease_renewal_bloc.dart';
import 'package:naseem/module/admin/lease/model/lease_renewal.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/module/doc_management/controller/cubit/document_cubit.dart';
import 'package:naseem/module/doc_management/controller/document_repo.dart';
import 'package:naseem/module/doc_management/view/document_picker.dart';
import 'package:naseem/module/doc_management/view/document_viewer_screen.dart';
import 'package:naseem/module/resident/home/controller/bloc/resident_details_bloc.dart';
import 'package:naseem/module/resident/home/model/resident_lease_details.dart';

class TenantRenewalScreen extends StatefulWidget {
  const TenantRenewalScreen({super.key, required this.leaseDetails});

  final ResidentLeaseDetails leaseDetails;

  @override
  State<TenantRenewalScreen> createState() => _TenantRenewalScreenState();
}

class _TenantRenewalScreenState extends State<TenantRenewalScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _chequeFormKey = GlobalKey<FormState>();

  final TextEditingController _chequeNumberController = TextEditingController();
  final TextEditingController _bankNameController = TextEditingController();
  final TextEditingController _chequeDateController = TextEditingController();
  final TextEditingController _chequeAmountController = TextEditingController();

  late final DocumentCubit _chequeDocCubit;
  DateTime? _chequeDate;
  bool _acceptedAgreement = false;
  bool _acceptedPaymentTerms = false;
  bool _acceptedRules = false;
  bool _isUploading = false;
  bool _chequePrefilled = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _chequeDocCubit = DocumentCubit(DocumentRepo());
    _load();
  }

  void _load() {
    context.read<LeaseRenewalBloc>().add(
      LoadLeaseRenewal(leaseId: widget.leaseDetails.leaseId),
    );
  }

  void _prefillChequeDefaults(LeaseRenewal renewal) {
    if (_chequePrefilled) return;
    final newLease = renewal.newLease;
    if (newLease == null) return;
    _chequePrefilled = true;

    _chequeDate = newLease.startDate;
    _chequeDateController.text = _fmtDate(newLease.startDate);

    final preview = renewal.newLeasePaymentPreview;
    final firstRent = preview
        .where((i) => !i.isSecurityDeposit)
        .firstOrNull;
    final defaultAmount = firstRent?.amount ?? newLease.annualRent;
    _chequeAmountController.text = defaultAmount.toStringAsFixed(2);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _chequeDocCubit.close();
    _chequeNumberController.dispose();
    _bankNameController.dispose();
    _chequeDateController.dispose();
    _chequeAmountController.dispose();
    super.dispose();
  }

  String _fmtDate(DateTime date) => DateFormat('d MMM yyyy').format(date);

  String _fmtAmount(double amount) =>
      'AED ${NumberFormat('#,##0.##').format(amount)}';

  LeaseRenewal? _extractRenewal(LeaseRenewalState state) {
    if (state is LeaseRenewalLoaded) return state.renewal;
    if (state is LeaseRenewalActionLoading) return state.renewal;
    if (state is LeaseRenewalActionSuccess) return state.renewal;
    if (state is LeaseRenewalFailed) return state.renewal;
    return null;
  }

  void _confirmRenew(LeaseRenewal renewal) {
    context.read<LeaseRenewalBloc>().add(
      RecordTenantRenewalDecision(
        renewalId: renewal.id,
        leaseId: widget.leaseDetails.leaseId,
        residentId: authentication.profile?.id ?? '',
        decision: 'renew',
      ),
    );
  }

  Future<void> _confirmMoveOut(LeaseRenewal renewal) async {
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => const ReasonDialogBody(
        title: 'Confirm Move-Out',
        cancelTitle: 'Back',
        submitTitle: 'Confirm Move-Out',
        isWarning: true,
      ),
    );
    if (reason == null || !mounted) return;

    context.read<LeaseRenewalBloc>().add(
      RecordTenantRenewalDecision(
        renewalId: renewal.id,
        leaseId: widget.leaseDetails.leaseId,
        residentId: authentication.profile?.id ?? '',
        decision: 'move_out',
        reason: reason,
      ),
    );
  }

  Future<void> _pickChequeDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _chequeDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _chequeDate = picked;
      _chequeDateController.text = _fmtDate(picked);
    });
  }

  Future<void> _submitAcceptance(LeaseRenewal renewal) async {
    FocusScope.of(context).unfocus();

    if (!_acceptedAgreement || !_acceptedPaymentTerms || !_acceptedRules) {
      Snack.error(
        'Please accept the lease agreement, payment terms, and community rules.',
      );
      _tabController.animateTo(2);
      return;
    }

    if (!(_chequeFormKey.currentState?.validate() ?? false)) {
      _tabController.animateTo(2);
      return;
    }

    final amount = double.tryParse(_chequeAmountController.text.trim());
    if (amount == null || amount <= 0 || _chequeDate == null) {
      Snack.error('Please enter valid cheque details.');
      return;
    }

    String? chequeCopyPath;
    if (_chequeDocCubit.hasNewFile) {
      setState(() => _isUploading = true);
      final residentId = authentication.profile?.id ?? 'resident';
      final uploaded = await _chequeDocCubit.upload(
        folder: 'renewals/$residentId/cheques',
      );
      if (mounted) setState(() => _isUploading = false);
      if (!mounted) return;
      if (uploaded == null) {
        Snack.error('Cheque copy upload failed.');
        return;
      }
      chequeCopyPath = uploaded.path;
      _chequeDocCubit.reset();
    }

    if (!mounted) return;

    context.read<LeaseRenewalBloc>().add(
      SubmitTenantRenewalAcceptance(
        renewalId: renewal.id,
        currentLeaseId: widget.leaseDetails.leaseId,
        residentId: authentication.profile?.id ?? '',
        chequeNumber: _chequeNumberController.text.trim(),
        chequeBankName: _bankNameController.text.trim(),
        chequeDate: _chequeDate!,
        chequeAmount: amount,
        chequeCopyPath: chequeCopyPath,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LeaseRenewalBloc, LeaseRenewalState>(
      listener: (context, state) {
        if (state is LeaseRenewalActionSuccess) {
          Snack.success(state.message);
          final residentId = authentication.profile?.id ?? '';
          if (residentId.isNotEmpty) {
            context.read<ResidentDetailsBloc>().add(
              FetchResidentDetails(residentId: residentId),
            );
          }
        } else if (state is LeaseRenewalFailed && state.renewal != null) {
          Snack.error(state.message);
        }
      },
      builder: (context, state) {
        final renewal = _extractRenewal(state);
        final isBusy = state is LeaseRenewalActionLoading || _isUploading;

        if (renewal != null &&
            renewal.status == LeaseRenewalStatus.termsShared) {
          _prefillChequeDefaults(renewal);
        }

        return Scaffold(
          appBar: CustomAppBar(
            title: 'Lease Renewal',
            leadingOnTap: () => Navigator.of(context).pop(true),
            actions: renewal == null
                ? null
                : [
                    Padding(
                      padding: const EdgeInsets.only(right: AppConsts.pMedium),
                      child: Center(
                        child: StatusTag(
                          status: renewal.effectiveStatus.label,
                          color: renewal.effectiveStatus.color,
                        ),
                      ),
                    ),
                  ],
          ),
          body: _buildBody(context, state, renewal, isBusy),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    LeaseRenewalState state,
    LeaseRenewal? renewal,
    bool isBusy,
  ) {
    if (state is LeaseRenewalLoading && renewal == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is LeaseRenewalFailed && renewal == null) {
      return ErrorStateView(message: state.message, retryOnTap: _load);
    }

    if (renewal == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppConsts.pSide),
          child: Text(
            'No active renewal proposal found for this lease.',
            style: context.bodyMedium?.copyWith(
              color: context.secondaryContainer,
            ),
          ),
        ),
      );
    }

    final status = renewal.effectiveStatus;

    if (status == LeaseRenewalStatus.proposalSent ||
        status == LeaseRenewalStatus.responseOverdue) {
      return _buildDecisionView(context, renewal, isBusy);
    }

    if (status == LeaseRenewalStatus.termsShared) {
      return _buildTermsAcceptanceTabs(context, renewal, isBusy);
    }

    return _buildStatusSummaryView(context, renewal, status);
  }

  Widget _buildDecisionView(
    BuildContext context,
    LeaseRenewal renewal,
    bool isBusy,
  ) {
    final isOverdue = renewal.isResponseOverdue;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConsts.pSide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Renewal Proposal',
            style: context.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppConsts.pMicro),
          Text(
            '${widget.leaseDetails.communityName} · ${widget.leaseDetails.unitName}',
            style: context.bodyMedium?.copyWith(
              color: context.secondaryContainer,
            ),
          ),
          const SizedBox(height: AppConsts.pMedium),

          if (isOverdue)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: AppConsts.pMedium),
              padding: const EdgeInsets.all(AppConsts.pSmall),
              decoration: BoxDecoration(
                color: context.error.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(AppConsts.rMacro),
              ),
              child: Text(
                'Confirmation deadline (${_fmtDate(renewal.confirmationDeadline)}) has passed. Please confirm your decision immediately.',
                style: context.bodySmall?.copyWith(color: context.error),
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
              children: [
                _infoRow(
                  context,
                  'Current Annual Rent',
                  _fmtAmount(renewal.currentRent),
                ),
                _infoRow(
                  context,
                  'Proposed New Rent',
                  _fmtAmount(renewal.proposedRent),
                  highlight: true,
                ),
                _infoRow(
                  context,
                  'Lease Expiry Date',
                  _fmtDate(widget.leaseDetails.endDate),
                ),
                _infoRow(
                  context,
                  'Confirm By (60-day Deadline)',
                  _fmtDate(renewal.confirmationDeadline),
                  isError: isOverdue,
                ),
                if (renewal.proposalNotes != null &&
                    renewal.proposalNotes!.isNotEmpty)
                  _infoRow(
                    context,
                    'Manager Notes',
                    renewal.proposalNotes!,
                    isLast: true,
                  ),
              ],
            ),
          ),

          const SizedBox(height: AppConsts.pLarge),

          CustomButton(
            label: 'Renew Lease',
            isLoading: isBusy,
            onPressed: () => _confirmRenew(renewal),
          ),
          const SizedBox(height: AppConsts.pMedium),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: isBusy ? null : () => _confirmMoveOut(renewal),
              style: OutlinedButton.styleFrom(
                foregroundColor: context.error,
                side: BorderSide(color: context.error),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppConsts.rSmall),
                ),
              ),
              child: const Text('Move Out'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTermsAcceptanceTabs(
    BuildContext context,
    LeaseRenewal renewal,
    bool isBusy,
  ) {
    final newLease = renewal.newLease;
    final preview = renewal.newLeasePaymentPreview;

    return Column(
      children: [
        TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'New Lease'),
            Tab(text: 'Payments'),
            Tab(text: 'Accept & Cheque'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              // Tab 1: New Lease Agreement
              SingleChildScrollView(
                padding: const EdgeInsets.all(AppConsts.pSide),
                child: newLease == null
                    ? const Text('New lease details unavailable.')
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            newLease.leaseNumber,
                            style: context.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: AppConsts.pMedium),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(AppConsts.pMedium),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                AppConsts.rSmall,
                              ),
                              border: Border.all(color: context.surface),
                            ),
                            child: Column(
                              children: [
                                _infoRow(
                                  context,
                                  'Start Date',
                                  _fmtDate(newLease.startDate),
                                ),
                                _infoRow(
                                  context,
                                  'Expiry Date',
                                  _fmtDate(newLease.endDate),
                                ),
                                _infoRow(
                                  context,
                                  'Annual Rent',
                                  _fmtAmount(newLease.annualRent),
                                  highlight: true,
                                ),
                                _infoRow(
                                  context,
                                  'Security Deposit',
                                  _fmtAmount(newLease.securityDeposit),
                                ),
                                _infoRow(
                                  context,
                                  'Payment Frequency',
                                  newLease.paymentFrequency.label,
                                ),
                                _infoRow(
                                  context,
                                  'Cheques',
                                  newLease.numberOfCheques.toString(),
                                  isLast: newLease.description == null,
                                ),
                                if (newLease.description != null &&
                                    newLease.description!.isNotEmpty)
                                  _infoRow(
                                    context,
                                    'Terms',
                                    newLease.description!,
                                    isLast: true,
                                  ),
                              ],
                            ),
                          ),
                          if (newLease.leaseUrl != null &&
                              newLease.leaseUrl!.isNotEmpty) ...[
                            const SizedBox(height: AppConsts.pMedium),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => DocumentViewerScreen(
                                        path: newLease.leaseUrl!,
                                      ),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.description_outlined),
                                label: const Text('View New Lease Document'),
                              ),
                            ),
                          ],
                        ],
                      ),
              ),

              // Tab 2: Payment Schedule Preview
              SingleChildScrollView(
                padding: const EdgeInsets.all(AppConsts.pSide),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final item in preview)
                      Container(
                        margin: const EdgeInsets.only(bottom: AppConsts.pSmall),
                        padding: const EdgeInsets.all(AppConsts.pMedium),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppConsts.rSmall),
                          border: Border.all(color: context.surface),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: context.bodyMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    'Due: ${_fmtDate(item.dueDate)}',
                                    style: context.bodySmall?.copyWith(
                                      color: context.secondaryContainer,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              _fmtAmount(item.amount),
                              style: context.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: context.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),

              // Tab 3: Terms Acceptance & Cheque Submission
              SingleChildScrollView(
                padding: const EdgeInsets.all(AppConsts.pSide),
                child: Form(
                  key: _chequeFormKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Community Rules & Terms',
                        style: context.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppConsts.pSmall),
                      for (var i = 0; i < kDefaultCommunityRules.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            '${i + 1}. ${kDefaultCommunityRules[i]}',
                            style: context.bodySmall,
                          ),
                        ),
                      const Divider(height: 24),

                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        value: _acceptedAgreement,
                        activeColor: context.primary,
                        onChanged: (v) =>
                            setState(() => _acceptedAgreement = v ?? false),
                        title: const Text(
                          'I have reviewed and accept the new lease agreement.',
                        ),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        value: _acceptedPaymentTerms,
                        activeColor: context.primary,
                        onChanged: (v) =>
                            setState(() => _acceptedPaymentTerms = v ?? false),
                        title: const Text(
                          'I accept the renewal payment schedule and terms.',
                        ),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        value: _acceptedRules,
                        activeColor: context.primary,
                        onChanged: (v) =>
                            setState(() => _acceptedRules = v ?? false),
                        title: const Text(
                          'I agree to abide by the community rules.',
                        ),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                      const SizedBox(height: AppConsts.pMedium),

                      Text(
                        'Renewal Cheque Submission',
                        style: context.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppConsts.pMedium),

                      CustomTextField(
                        controller: _chequeNumberController,
                        labelText: 'Cheque Number',
                        hintText: 'Enter cheque number',
                        validator: (v) => InputVaildator.required(v),
                      ),
                      const SizedBox(height: AppConsts.pMedium),

                      CustomTextField(
                        controller: _bankNameController,
                        labelText: 'Bank Name',
                        hintText: 'Enter bank name',
                        validator: (v) => InputVaildator.required(v),
                      ),
                      const SizedBox(height: AppConsts.pMedium),

                      CustomTextField(
                        controller: _chequeDateController,
                        labelText: 'Cheque Date',
                        hintText: 'Select cheque date',
                        readOnly: true,
                        suffixIcon: const Icon(Icons.calendar_month_outlined),
                        onTap: _pickChequeDate,
                        validator: (v) => InputVaildator.required(v),
                      ),
                      const SizedBox(height: AppConsts.pMedium),

                      CustomTextField(
                        controller: _chequeAmountController,
                        labelText: 'Cheque Amount (AED)',
                        hintText: 'Enter amount',
                        textInputType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        validator: (v) => InputVaildator.required(v),
                      ),
                      const SizedBox(height: AppConsts.pMedium),

                      DocumentPicker(
                        label: 'Cheque Copy (Optional)',
                        cubit: _chequeDocCubit,
                      ),
                      const SizedBox(height: AppConsts.pLarge),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppConsts.pSide,
              AppConsts.pSmall,
              AppConsts.pSide,
              AppConsts.pMedium,
            ),
            child: CustomButton(
              label: _isUploading
                  ? 'Uploading...'
                  : 'Accept & Submit Renewal',
              isLoading: isBusy,
              onPressed: () => _submitAcceptance(renewal),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusSummaryView(
    BuildContext context,
    LeaseRenewal renewal,
    LeaseRenewalStatus status,
  ) {
    final (IconData icon, String title, String desc) = switch (status) {
      LeaseRenewalStatus.confirmed => (
        Icons.hourglass_top_rounded,
        'Renewal Confirmed',
        'Thank you for confirming your lease renewal. Your property manager is preparing the new lease agreement and payment schedule.',
      ),
      LeaseRenewalStatus.tenantAccepted => (
        Icons.verified_outlined,
        'Acceptance & Cheque Submitted',
        'Your acceptance and cheque details have been submitted. Your property manager will finalize and activate your renewed lease.',
      ),
      LeaseRenewalStatus.completed => (
        Icons.check_circle_outline,
        'Lease Renewed Successfully',
        'Your renewed lease agreement has been finalized while keeping your current lease active until its expiry date.',
      ),
      LeaseRenewalStatus.movedOut => (
        Icons.exit_to_app_rounded,
        'Move-Out Recorded',
        'Your decision to move out has been recorded. Your property manager will schedule a property inspection and coordinate your security deposit settlement.',
      ),
      _ => (
        Icons.info_outline,
        status.label,
        'Your renewal workflow status is ${status.label}.',
      ),
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConsts.pExtraLarge),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: status.color.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 36, color: status.color),
            ),
            const SizedBox(height: AppConsts.pLarge),
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppConsts.pSmall),
            Text(
              desc,
              textAlign: TextAlign.center,
              style: context.bodyMedium?.copyWith(
                color: context.secondaryContainer,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(
    BuildContext context,
    String label,
    String value, {
    bool highlight = false,
    bool isError = false,
    bool isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : AppConsts.pSmall),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: context.bodyMedium?.copyWith(
                color: context.secondaryContainer,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: context.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: isError
                    ? context.error
                    : highlight
                    ? context.primary
                    : context.secondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
