import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/enum/lease_status.dart';
import 'package:naseem/core/enum/payment_frequency.dart';
import 'package:naseem/core/utils/payment_schedule_preview.dart';
import 'package:naseem/core/utils/snackbar_manager.dart';
import 'package:naseem/core/widgets/status_tag.dart';
import 'package:naseem/module/admin/lease/model/lease.dart';
import 'package:naseem/module/admin/lease/model/tenant_onboarding_data.dart';
import 'package:naseem/module/doc_management/view/document_viewer_screen.dart';

import '../../controller/bloc/tenant_onboarding_bloc.dart';

class LeaseReviewTab extends StatefulWidget {
  const LeaseReviewTab({
    super.key,
    required this.data,
    required this.isReadOnly,
  });

  final TenantOnboardingData data;
  final bool isReadOnly;

  @override
  State<LeaseReviewTab> createState() => _LeaseReviewTabState();
}

class _LeaseReviewTabState extends State<LeaseReviewTab>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late final TabController _subTabController;
  late bool _rulesAccepted;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _subTabController = TabController(length: 3, vsync: this);
    _rulesAccepted = widget.data.movement.rulesAccepted;
  }

  @override
  void dispose() {
    _subTabController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_rulesAccepted) {
      Snack.error('Please review and accept the community rules to continue.');
      _subTabController.animateTo(2);
      return;
    }

    context.read<TenantOnboardingBloc>().add(
      SubmitTenantOnboarding(
        leaseId: widget.data.lease.id,
        movementId: widget.data.movement.id,
        rulesAccepted: true,
      ),
    );
  }

  String _formatDate(DateTime date) => DateFormat('d MMM yyyy').format(date);

  String _formatAmount(double amount) =>
      'AED ${NumberFormat('#,##0.##').format(amount)}';

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final isSaving = context.select<TenantOnboardingBloc, bool>(
      (bloc) => bloc.state is TenantOnboardingSaving,
    );

    return Column(
      children: [
        TabBar(
          controller: _subTabController,
          isScrollable: false,
          tabs: const [
            Tab(text: 'Agreement'),
            Tab(text: 'Payments'),
            Tab(text: 'Rules'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _subTabController,
            children: [
              _buildLeaseAgreementSubTab(context),
              _buildPaymentScheduleSubTab(context),
              _buildCommunityRulesSubTab(context),
            ],
          ),
        ),
        if (!widget.isReadOnly)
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
                label: 'Submit for Approval',
                isLoading: isSaving,
                onPressed: _submit,
              ),
            ),
          ),
      ],
    );
  }

  // ------------------------------------------------------------------ Sub-tab 1
  Widget _buildLeaseAgreementSubTab(BuildContext context) {
    final lease = widget.data.lease;
    final effectiveStatus = lease.effectiveStatus;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConsts.pSide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  lease.leaseNumber,
                  style: context.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              StatusTag(
                status: effectiveStatus.label,
                color: effectiveStatus.color,
              ),
            ],
          ),
          const SizedBox(height: AppConsts.pMedium),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppConsts.pMedium),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppConsts.rSmall),
              border: Border.all(color: context.surface),
            ),
            child: Column(
              children: [
                if (widget.data.communityName != null)
                  _infoRow(context, 'Community', widget.data.communityName!),
                if (widget.data.unitName != null)
                  _infoRow(context, 'Unit', widget.data.unitName!),
                _infoRow(context, 'Start Date', _formatDate(lease.startDate)),
                _infoRow(context, 'End Date', _formatDate(lease.endDate)),
                _infoRow(
                  context,
                  'Annual Rent',
                  _formatAmount(lease.annualRent),
                ),
                _infoRow(
                  context,
                  'Security Deposit',
                  _formatAmount(lease.securityDeposit),
                ),
                _infoRow(
                  context,
                  'Payment Frequency',
                  lease.paymentFrequency.label,
                ),
                _infoRow(
                  context,
                  'Number of Cheques',
                  lease.numberOfCheques.toString(),
                  isLast: lease.description == null ||
                      lease.description!.trim().isEmpty,
                ),
                if (lease.description != null &&
                    lease.description!.trim().isNotEmpty)
                  _infoRow(
                    context,
                    'Notes',
                    lease.description!.trim(),
                    isLast: true,
                  ),
              ],
            ),
          ),

          if (lease.leaseUrl != null && lease.leaseUrl!.trim().isNotEmpty) ...[
            const SizedBox(height: AppConsts.pMedium),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          DocumentViewerScreen(path: lease.leaseUrl!),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: context.primary,
                  side: BorderSide(color: context.primary),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppConsts.rSmall),
                  ),
                ),
                icon: const Icon(Icons.description_outlined),
                label: const Text('View Lease Document'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _infoRow(
    BuildContext context,
    String label,
    String value, {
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
          const SizedBox(width: AppConsts.pSmall),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: context.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------------ Sub-tab 2
  Widget _buildPaymentScheduleSubTab(BuildContext context) {
    final schedule = widget.data.paymentSchedulePreview;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConsts.pSide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppConsts.pSmall),
            decoration: BoxDecoration(
              color: context.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppConsts.rMacro),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, size: 18, color: context.primary),
                const SizedBox(width: AppConsts.pSmall),
                Expanded(
                  child: Text(
                    'Preview schedule. Payment records will be created automatically once the manager approves your onboarding.',
                    style: context.bodySmall?.copyWith(
                      color: context.secondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppConsts.pMedium),

          if (schedule.isEmpty)
            Text(
              'No payment schedule available for this lease.',
              style: context.bodyMedium?.copyWith(
                color: context.secondaryContainer,
              ),
            )
          else
            for (final item in schedule)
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
                          const SizedBox(height: 4),
                          Text(
                            'Due: ${_formatDate(item.dueDate)}',
                            style: context.bodySmall?.copyWith(
                              color: context.secondaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      _formatAmount(item.amount),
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
    );
  }

  // ------------------------------------------------------------------ Sub-tab 3
  Widget _buildCommunityRulesSubTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConsts.pSide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Community Rules & Guidelines',
            style: context.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppConsts.pMedium),

          for (var i = 0; i < kDefaultCommunityRules.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: AppConsts.pSmall),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${i + 1}.',
                    style: context.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.primary,
                    ),
                  ),
                  const SizedBox(width: AppConsts.pSmall),
                  Expanded(
                    child: Text(
                      kDefaultCommunityRules[i],
                      style: context.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: AppConsts.pMedium),
          const Divider(),

          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: _rulesAccepted,
            activeColor: context.primary,
            onChanged: widget.isReadOnly
                ? null
                : (val) => setState(() => _rulesAccepted = val ?? false),
            title: Text(
              'I have reviewed the lease details and agree to follow the community rules.',
              style: context.bodyMedium,
            ),
            controlAffinity: ListTileControlAffinity.leading,
          ),
        ],
      ),
    );
  }
}
