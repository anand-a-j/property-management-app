import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/utils/input_vaildator.dart';
import 'package:naseem/module/admin/lease/model/lease_co_occupant.dart';
import 'package:naseem/module/admin/lease/model/tenant_onboarding_data.dart';

import '../../controller/bloc/tenant_onboarding_bloc.dart';

class CoOccupantsTab extends StatefulWidget {
  const CoOccupantsTab({
    super.key,
    required this.data,
    required this.isReadOnly,
  });

  final TenantOnboardingData data;
  final bool isReadOnly;

  @override
  State<CoOccupantsTab> createState() => _CoOccupantsTabState();
}

class _CoOccupantFieldGroup {
  final TextEditingController nameController;
  String? relationship;

  _CoOccupantFieldGroup({String name = '', this.relationship})
    : nameController = TextEditingController(text: name);

  void dispose() {
    nameController.dispose();
  }
}

class _CoOccupantsTabState extends State<CoOccupantsTab>
    with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  final List<_CoOccupantFieldGroup> _entries = [];

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _loadEntries(widget.data.coOccupants);
  }

  @override
  void didUpdateWidget(covariant CoOccupantsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data.coOccupants != widget.data.coOccupants &&
        widget.isReadOnly) {
      _clearEntries();
      _loadEntries(widget.data.coOccupants);
    }
  }

  void _loadEntries(List<LeaseCoOccupant> list) {
    for (final item in list) {
      final rel = item.relationship?.trim();
      _entries.add(
        _CoOccupantFieldGroup(
          name: item.name,
          relationship: (rel != null && rel.isNotEmpty) ? rel : null,
        ),
      );
    }
  }

  void _clearEntries() {
    for (final entry in _entries) {
      entry.dispose();
    }
    _entries.clear();
  }

  void _addEntry() {
    setState(() {
      _entries.add(_CoOccupantFieldGroup());
    });
  }

  void _removeEntry(int index) {
    setState(() {
      _entries[index].dispose();
      _entries.removeAt(index);
    });
  }

  @override
  void dispose() {
    _clearEntries();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final coOccupants = _entries
        .map(
          (e) => LeaseCoOccupant(
            name: e.nameController.text.trim(),
            relationship: e.relationship?.trim(),
          ),
        )
        .toList();

    context.read<TenantOnboardingBloc>().add(
      SaveOnboardingCoOccupants(
        leaseId: widget.data.lease.id,
        movementId: widget.data.movement.id,
        coOccupants: coOccupants,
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
                    'Co-Occupants',
                    style: context.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppConsts.pMicro),
                  Text(
                    widget.isReadOnly
                        ? 'Additional residents living in this unit.'
                        : 'Add family members or co-occupants staying in the unit (optional).',
                    style: context.bodyMedium?.copyWith(
                      color: context.secondaryContainer,
                    ),
                  ),
                  const SizedBox(height: AppConsts.pLarge),

                  if (_entries.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppConsts.pLarge),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppConsts.rSmall),
                        border: Border.all(color: context.surface),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.people_outline,
                            size: 32,
                            color: context.secondaryContainer,
                          ),
                          const SizedBox(height: AppConsts.pSmall),
                          Text(
                            'No co-occupants added',
                            style: context.bodyMedium?.copyWith(
                              color: context.secondaryContainer,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    for (var i = 0; i < _entries.length; i++)
                      _buildEntryCard(context, i),

                  if (!widget.isReadOnly) ...[
                    const SizedBox(height: AppConsts.pMedium),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _addEntry,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: context.primary,
                          side: BorderSide(color: context.primary),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppConsts.rSmall,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.add),
                        label: const Text('Add Co-Occupant'),
                      ),
                    ),
                  ],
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

  Widget _buildEntryCard(BuildContext context, int index) {
    final entry = _entries[index];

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
                'Co-Occupant ${index + 1}',
                style: context.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              if (!widget.isReadOnly)
                IconButton(
                  tooltip: 'Remove',
                  onPressed: () => _removeEntry(index),
                  icon: Icon(Icons.delete_outline, color: context.error),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
            ],
          ),
          const SizedBox(height: AppConsts.pSmall),
          CustomTextField(
            controller: entry.nameController,
            labelText: 'Full Name',
            hintText: 'Enter full name',
            textInputType: TextInputType.name,
            readOnly: widget.isReadOnly,
            validator: (v) => InputVaildator.required(v),
          ),
          const SizedBox(height: AppConsts.pMedium),
          CustomDropdownField<String>(
            key: ValueKey('rel_${index}_${entry.relationship}'),
            items: LeaseCoOccupant.relationshipOptions,
            initialValue: entry.relationship,
            labelText: 'Relationship',
            hintText: 'Select relationship',
            itemLabel: (item) => item,
            enabled: !widget.isReadOnly,
            readOnly: true,
            onChanged: widget.isReadOnly
                ? null
                : (value) {
                    setState(() {
                      entry.relationship = value;
                    });
                  },
          ),
        ],
      ),
    );
  }
}
