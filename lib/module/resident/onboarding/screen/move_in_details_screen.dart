import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/utils/input_vaildator.dart';
import 'package:naseem/core/utils/snackbar_manager.dart';
import 'package:naseem/module/admin/lease/model/lease_vehicle.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/module/resident/home/controller/bloc/resident_details_bloc.dart';

import '../controller/bloc/tenant_onboarding_bloc.dart';

class MoveInDetailsScreen extends StatefulWidget {
  const MoveInDetailsScreen({
    super.key,
    required this.leaseId,
    required this.movementId,
  });

  final String leaseId;
  final String movementId;

  @override
  State<MoveInDetailsScreen> createState() => _MoveInDetailsScreenState();
}

class _VehicleFieldGroup {
  final TextEditingController typeController;
  final TextEditingController regNumberController;

  _VehicleFieldGroup({String type = '', String regNumber = ''})
    : typeController = TextEditingController(text: type),
      regNumberController = TextEditingController(text: regNumber);

  void dispose() {
    typeController.dispose();
    regNumberController.dispose();
  }
}

class _MoveInDetailsScreenState extends State<MoveInDetailsScreen> {
  final _formKey = GlobalKey<FormState>();

  bool _hasVehicle = false;
  final List<_VehicleFieldGroup> _vehicles = [];

  final TextEditingController _accessCardsController = TextEditingController();
  final TextEditingController _moveInDateTimeController =
      TextEditingController();

  DateTime? _preferredMoveInAt;

  @override
  void dispose() {
    for (final v in _vehicles) {
      v.dispose();
    }
    _accessCardsController.dispose();
    _moveInDateTimeController.dispose();
    super.dispose();
  }

  void _setHasVehicle(bool value) {
    setState(() {
      _hasVehicle = value;
      if (_hasVehicle && _vehicles.isEmpty) {
        _vehicles.add(_VehicleFieldGroup());
      }
    });
  }

  void _addVehicle() {
    setState(() {
      _vehicles.add(_VehicleFieldGroup());
    });
  }

  void _removeVehicle(int index) {
    setState(() {
      _vehicles[index].dispose();
      _vehicles.removeAt(index);
      if (_vehicles.isEmpty) {
        _hasVehicle = false;
      }
    });
  }

  Future<void> _pickMoveInDateTime() async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _preferredMoveInAt ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 2),
    );

    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: _preferredMoveInAt != null
          ? TimeOfDay.fromDateTime(_preferredMoveInAt!)
          : const TimeOfDay(hour: 10, minute: 0),
    );

    if (pickedTime == null || !mounted) return;

    final combined = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    setState(() {
      _preferredMoveInAt = combined;
      _moveInDateTimeController.text = DateFormat(
        'EEE, d MMM yyyy · h:mm a',
      ).format(combined);
    });
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (_preferredMoveInAt == null) {
      Snack.error('Please select your preferred move-in date and time.');
      return;
    }

    int? accessCards;
    final cardsText = _accessCardsController.text.trim();
    if (cardsText.isNotEmpty) {
      accessCards = int.tryParse(cardsText);
      if (accessCards == null || accessCards < 0) {
        Snack.error('Enter a valid number of access cards / keys.');
        return;
      }
    }

    final vehiclesList = _hasVehicle
        ? _vehicles
              .map(
                (v) => LeaseVehicle(
                  vehicleType: v.typeController.text.trim(),
                  registrationNumber: v.regNumberController.text.trim(),
                ),
              )
              .toList()
        : const <LeaseVehicle>[];

    context.read<TenantOnboardingBloc>().add(
      SubmitMoveInLogistics(
        leaseId: widget.leaseId,
        movementId: widget.movementId,
        hasVehicle: _hasVehicle,
        vehicles: vehiclesList,
        accessCardsCount: accessCards,
        preferredMoveInAt: _preferredMoveInAt!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSaving = context.select<TenantOnboardingBloc, bool>(
      (bloc) => bloc.state is TenantOnboardingSaving,
    );

    return BlocListener<TenantOnboardingBloc, TenantOnboardingState>(
      listener: (context, state) {
        if (state is TenantMoveInLogisticsSubmitted) {
          Snack.success(state.message);
          final residentId = authentication.profile?.id ?? '';
          if (residentId.isNotEmpty) {
            context.read<ResidentDetailsBloc>().add(
              FetchResidentDetails(residentId: residentId),
            );
          }
          if (context.mounted) {
            Navigator.of(context).pop(true);
          }
        } else if (state is TenantOnboardingFailed) {
          Snack.error(state.message);
        }
      },
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'Move-In Details',
          leadingOnTap: () => Navigator.of(context).pop(),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConsts.pSide),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppConsts.pMedium),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(AppConsts.rSmall),
                      border: Border.all(
                        color: Colors.green.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle_outline,
                          color: Colors.green,
                        ),
                        const SizedBox(width: AppConsts.pSmall),
                        Expanded(
                          child: Text(
                            'Your onboarding is approved! Complete your move-in details so security can prepare for your arrival.',
                            style: context.bodySmall?.copyWith(
                              color: context.secondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppConsts.pLarge),

                  Text(
                    'Do you own a vehicle?',
                    style: context.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppConsts.pSmall),
                  Row(
                    children: [
                      Expanded(
                        child: _choiceChip(
                          context,
                          label: 'Yes',
                          selected: _hasVehicle,
                          onTap: () => _setHasVehicle(true),
                        ),
                      ),
                      const SizedBox(width: AppConsts.pMedium),
                      Expanded(
                        child: _choiceChip(
                          context,
                          label: 'No',
                          selected: !_hasVehicle,
                          onTap: () => _setHasVehicle(false),
                        ),
                      ),
                    ],
                  ),

                  if (_hasVehicle) ...[
                    const SizedBox(height: AppConsts.pMedium),
                    for (var i = 0; i < _vehicles.length; i++)
                      _buildVehicleCard(context, i),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _addVehicle,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: context.primary,
                          side: BorderSide(color: context.primary),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppConsts.rSmall,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.add),
                        label: const Text('Add Another Vehicle'),
                      ),
                    ),
                  ],

                  const SizedBox(height: AppConsts.pLarge),

                  CustomTextField(
                    controller: _accessCardsController,
                    labelText: 'Access Cards / Keys Required (Optional)',
                    hintText: 'e.g. 2',
                    textInputType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return null;
                      final parsed = int.tryParse(value.trim());
                      if (parsed == null || parsed < 0) {
                        return 'Enter a valid number';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: AppConsts.pSide),

                  CustomTextField(
                    controller: _moveInDateTimeController,
                    labelText: 'Preferred Move-In Date & Time',
                    hintText: 'Select date and time',
                    readOnly: true,
                    suffixIcon: const Icon(Icons.calendar_month_outlined),
                    onTap: _pickMoveInDateTime,
                    validator: (v) => InputVaildator.required(v),
                  ),

                  const SizedBox(height: AppConsts.pLarge),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppConsts.pSide,
              AppConsts.pSmall,
              AppConsts.pSide,
              AppConsts.pMedium,
            ),
            child: CustomButton(
              label: 'Submit Move-In Details',
              isLoading: isSaving,
              onPressed: _submit,
            ),
          ),
        ),
      ),
    );
  }

  Widget _choiceChip(
    BuildContext context, {
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConsts.rSmall),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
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

  Widget _buildVehicleCard(BuildContext context, int index) {
    final group = _vehicles[index];
    return Container(
      margin: const EdgeInsets.only(bottom: AppConsts.pMedium),
      padding: const EdgeInsets.all(AppConsts.pMedium),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConsts.rSmall),
        border: Border.all(color: context.surface),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Vehicle ${index + 1}',
                style: context.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              IconButton(
                tooltip: 'Remove vehicle',
                onPressed: () => _removeVehicle(index),
                icon: Icon(Icons.delete_outline, color: context.error),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: AppConsts.pSmall),
          CustomTextField(
            controller: group.typeController,
            labelText: 'Vehicle Type',
            hintText: 'e.g. Sedan, SUV, Motorcycle',
            textInputType: TextInputType.text,
            validator: (v) => InputVaildator.required(v),
          ),
          const SizedBox(height: AppConsts.pMedium),
          CustomTextField(
            controller: group.regNumberController,
            labelText: 'Registration Number',
            hintText: 'e.g. DXB A 12345',
            textInputType: TextInputType.text,
            validator: (v) => InputVaildator.required(v),
          ),
        ],
      ),
    );
  }
}
