class TenantOnboardingArgs {
  final String leaseId;
  final String? movementId;
  final bool isReadOnly;

  const TenantOnboardingArgs({
    required this.leaseId,
    this.movementId,
    this.isReadOnly = false,
  });
}
