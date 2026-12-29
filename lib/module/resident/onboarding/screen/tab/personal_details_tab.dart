import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/utils/input_vaildator.dart';
import 'package:naseem/module/admin/lease/model/tenant_onboarding_data.dart';

import '../../controller/bloc/tenant_onboarding_bloc.dart';

class PersonalDetailsTab extends StatefulWidget {
  const PersonalDetailsTab({
    super.key,
    required this.data,
    required this.isReadOnly,
  });

  final TenantOnboardingData data;
  final bool isReadOnly;

  @override
  State<PersonalDetailsTab> createState() => _PersonalDetailsTabState();
}

class _PersonalDetailsTabState extends State<PersonalDetailsTab>
    with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _emiratesIdController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _emiratesIdController = TextEditingController();
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
    _prefill(widget.data);
  }

  @override
  void didUpdateWidget(covariant PersonalDetailsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data.profile.id != widget.data.profile.id ||
        oldWidget.data.profileDetails != widget.data.profileDetails) {
      _prefill(widget.data);
    }
  }

  void _prefill(TenantOnboardingData data) {
    final details = data.profileDetails;
    final nameParts = data.profile.name.trim().split(RegExp(r'\s+'));

    final firstName = (details?.firstName.trim().isNotEmpty ?? false)
        ? details!.firstName.trim()
        : (nameParts.isNotEmpty ? nameParts.first : '');

    final lastName = (details?.lastName.trim().isNotEmpty ?? false)
        ? details!.lastName.trim()
        : (nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '');

    _firstNameController.text = firstName;
    _lastNameController.text = lastName;
    _emiratesIdController.text = details?.emiratesId?.trim() ?? '';
    _phoneController.text = data.profile.phone?.trim() ?? '';
    _emailController.text = data.profile.email.trim();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emiratesIdController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    context.read<TenantOnboardingBloc>().add(
      SaveOnboardingPersonalDetails(
        leaseId: widget.data.lease.id,
        movementId: widget.data.movement.id,
        residentId: widget.data.profile.id,
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        phone: _phoneController.text.trim(),
        emiratesId: _emiratesIdController.text.trim(),
      ),
    );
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
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Personal Details',
                    style: context.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppConsts.pMicro),
                  Text(
                    widget.isReadOnly
                        ? 'Review the personal details submitted by the tenant.'
                        : 'Review and update your details prefilled by your property manager.',
                    style: context.bodyMedium?.copyWith(
                      color: context.secondaryContainer,
                    ),
                  ),
                  const SizedBox(height: AppConsts.pLarge),

                  CustomTextField(
                    controller: _firstNameController,
                    labelText: 'First Name',
                    hintText: 'Enter first name',
                    textInputType: TextInputType.name,
                    readOnly: widget.isReadOnly,
                    validator: (v) => InputVaildator.required(v),
                  ),
                  const SizedBox(height: AppConsts.pSide),

                  CustomTextField(
                    controller: _lastNameController,
                    labelText: 'Last Name',
                    hintText: 'Enter last name',
                    textInputType: TextInputType.name,
                    readOnly: widget.isReadOnly,
                    validator: (v) => InputVaildator.required(v),
                  ),
                  const SizedBox(height: AppConsts.pSide),

                  CustomTextField(
                    controller: _emiratesIdController,
                    labelText: 'Emirates ID',
                    hintText: '784-XXXX-XXXXXXX-X',
                    textInputType: TextInputType.text,
                    readOnly: widget.isReadOnly,
                    validator: (v) => InputVaildator.validateEmiratesId(v),
                  ),
                  const SizedBox(height: AppConsts.pSide),

                  CustomTextField(
                    controller: _phoneController,
                    labelText: 'Phone Number',
                    hintText: 'Enter phone number',
                    textInputType: TextInputType.phone,
                    readOnly: widget.isReadOnly,
                    validator: (v) => InputVaildator.required(v),
                  ),
                  const SizedBox(height: AppConsts.pSide),

                  CustomTextField(
                    controller: _emailController,
                    labelText: 'Email Address',
                    hintText: 'Email address',
                    textInputType: TextInputType.emailAddress,
                    readOnly: true,
                    enabled: false,
                  ),
                  const SizedBox(height: AppConsts.pLarge),
                ],
              ),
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
                label: 'Continue',
                isLoading: isSaving,
                onPressed: _submit,
              ),
            ),
          ),
      ],
    );
  }
}
