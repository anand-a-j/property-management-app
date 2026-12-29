import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/utils/snackbar_manager.dart';
import 'package:naseem/module/admin/lease/model/tenant_onboarding_data.dart';
import 'package:naseem/module/doc_management/controller/cubit/document_cubit.dart';
import 'package:naseem/module/doc_management/controller/document_repo.dart';
import 'package:naseem/module/doc_management/view/document_picker.dart';

import '../../controller/bloc/tenant_onboarding_bloc.dart';

class IdentityVerificationTab extends StatefulWidget {
  const IdentityVerificationTab({
    super.key,
    required this.data,
    required this.isReadOnly,
  });

  final TenantOnboardingData data;
  final bool isReadOnly;

  @override
  State<IdentityVerificationTab> createState() =>
      _IdentityVerificationTabState();
}

class _IdentityVerificationTabState extends State<IdentityVerificationTab>
    with AutomaticKeepAliveClientMixin {
  late final DocumentCubit _emiratesIdCubit;
  late final DocumentCubit _passportCubit;
  late final DocumentCubit _visaCubit;

  String? _existingEmiratesIdPath;
  String? _existingPassportPath;
  String? _existingVisaPath;

  bool _isUploading = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    final repo = DocumentRepo();
    _emiratesIdCubit = DocumentCubit(repo);
    _passportCubit = DocumentCubit(repo);
    _visaCubit = DocumentCubit(repo);
    _syncExistingPaths(widget.data);
  }

  @override
  void didUpdateWidget(covariant IdentityVerificationTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data.profileDetails != widget.data.profileDetails) {
      _syncExistingPaths(widget.data);
    }
  }

  void _syncExistingPaths(TenantOnboardingData data) {
    _existingEmiratesIdPath = data.profileDetails?.emiratesIdDocPath;
    _existingPassportPath = data.profileDetails?.passportDocPath;
    _existingVisaPath = data.profileDetails?.visaDocPath;
  }

  @override
  void dispose() {
    _emiratesIdCubit.close();
    _passportCubit.close();
    _visaCubit.close();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    final hasEmiratesId =
        _emiratesIdCubit.hasNewFile ||
        (_existingEmiratesIdPath?.trim().isNotEmpty ?? false);
    final hasPassport =
        _passportCubit.hasNewFile ||
        (_existingPassportPath?.trim().isNotEmpty ?? false);
    final hasVisa =
        _visaCubit.hasNewFile ||
        (_existingVisaPath?.trim().isNotEmpty ?? false);

    if (!hasEmiratesId) {
      Snack.error('Please upload your Emirates ID.');
      return;
    }
    if (!hasPassport) {
      Snack.error('Please upload your Passport.');
      return;
    }
    if (!hasVisa) {
      Snack.error('Please upload your Visa page.');
      return;
    }

    setState(() => _isUploading = true);

    try {
      final residentId = widget.data.profile.id;
      String? emiratesIdPath = _existingEmiratesIdPath;
      String? passportPath = _existingPassportPath;
      String? visaPath = _existingVisaPath;

      if (_emiratesIdCubit.hasNewFile) {
        final doc = await _emiratesIdCubit.upload(
          folder: 'residents/$residentId/emirates_id',
        );
        if (!mounted) return;
        if (doc == null) {
          Snack.error('Failed to upload Emirates ID.');
          return;
        }
        emiratesIdPath = doc.path;
        // _emiratesIdCubit.reset();
      }

      if (_passportCubit.hasNewFile) {
        final doc = await _passportCubit.upload(
          folder: 'residents/$residentId/passport',
        );
        if (!mounted) return;
        if (doc == null) {
          Snack.error('Failed to upload Passport.');
          return;
        }
        passportPath = doc.path;
        // _passportCubit.reset();
      }

      if (_visaCubit.hasNewFile) {
        final doc = await _visaCubit.upload(
          folder: 'residents/$residentId/visa',
        );
        if (!mounted) return;
        if (doc == null) {
          Snack.error('Failed to upload Visa page.');
          return;
        }
        visaPath = doc.path;
        // _visaCubit.reset();
      }

      if (!mounted) return;

      context.read<TenantOnboardingBloc>().add(
        SaveOnboardingIdentityDocs(
          leaseId: widget.data.lease.id,
          movementId: widget.data.movement.id,
          residentId: residentId,
          emiratesIdDocPath: emiratesIdPath!,
          passportDocPath: passportPath!,
          visaDocPath: visaPath!,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isUploading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final isSaving = context.select<TenantOnboardingBloc, bool>(
      (bloc) => bloc.state is TenantOnboardingSaving,
    );

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConsts.pSide),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Identity Verification',
                  style: context.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppConsts.pMicro),
                Text(
                  widget.isReadOnly
                      ? 'Tap the eye icon to inspect each document uploaded by the tenant.'
                      : 'Upload clear copies of your Emirates ID, Passport, and Visa page.',
                  style: context.bodyMedium?.copyWith(
                    color: context.secondaryContainer,
                  ),
                ),
                const SizedBox(height: AppConsts.pLarge),

                DocumentPicker(
                  label: 'Emirates ID',
                  cubit: _emiratesIdCubit,
                  existingPath: _existingEmiratesIdPath,
                  readOnly: widget.isReadOnly,
                  onExistingRemoved: () {
                    setState(() => _existingEmiratesIdPath = null);
                  },
                ),
                const SizedBox(height: AppConsts.pSide),

                DocumentPicker(
                  label: 'Passport',
                  cubit: _passportCubit,
                  existingPath: _existingPassportPath,
                  readOnly: widget.isReadOnly,
                  onExistingRemoved: () {
                    setState(() => _existingPassportPath = null);
                  },
                ),
                const SizedBox(height: AppConsts.pSide),

                DocumentPicker(
                  label: 'Visa Page',
                  cubit: _visaCubit,
                  existingPath: _existingVisaPath,
                  readOnly: widget.isReadOnly,
                  onExistingRemoved: () {
                    setState(() => _existingVisaPath = null);
                  },
                ),
                const SizedBox(height: AppConsts.pLarge),
              ],
            ),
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
                label: _isUploading ? 'Uploading...' : 'Continue',
                isLoading: _isUploading || isSaving,
                onPressed: _submit,
              ),
            ),
          ),
      ],
    );
  }
}
