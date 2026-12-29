import 'package:flutter/material.dart';
import 'package:naseem/core/core.dart' show CustomTextField;
import 'package:naseem/core/extension/common.dart';

class ReasonDialogBody extends StatefulWidget {
  const ReasonDialogBody({
    super.key,
    required this.title,
    this.cancelTitle = 'Cancel',
    this.submitTitle = 'Reject',
    this.isWarning = true,
    this.isLoading = false,
  });

  final String title;
  final String cancelTitle;
  final String submitTitle;
  final bool isWarning;
  final bool isLoading;

  @override
  State<ReasonDialogBody> createState() => _ReasonDialogBodyState();
}

class _ReasonDialogBodyState extends State<ReasonDialogBody> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (widget.isLoading) return;

    if (_formKey.currentState!.validate()) {
      Navigator.pop(context, _controller.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: context.onPrimary,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: context.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: context.secondary,
                  ),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _controller,
                  hintText: 'Enter reason',
                  labelText: 'Reason',
                  maxLines: 3,
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Reason is required'
                      : null,
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: widget.isLoading
                            ? null
                            : () => Navigator.pop(context),
                        child: Container(
                          height: 43,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            border: Border.all(
                              width: 1,
                              color: context.secondary.withValues(alpha: 0.35),
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              widget.cancelTitle,
                              style: context.bodyLarge?.copyWith(
                                color: context.secondary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: widget.isLoading ? null : _onSubmit,
                        child: Container(
                          height: 43,
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: widget.isWarning
                                ? context.error
                                : context.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: widget.isLoading
                                ? SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: context.onPrimary,
                                    ),
                                  )
                                : Text(
                                    widget.submitTitle,
                                    style: context.bodyLarge?.copyWith(
                                      color: context.onPrimary,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
