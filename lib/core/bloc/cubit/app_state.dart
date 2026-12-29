part of 'app_cubit.dart';

class AppState {
  final String? leaseId;
  final String? unitId;
  final String? communityId;
  final DateTime? leaseStartDate;
  final bool hasActiveLease;
  final String drawerTitle;
  final String selectedDrawerKey;

  const AppState({
    this.leaseId,
    this.unitId,
    this.communityId,
    this.leaseStartDate,
    this.hasActiveLease = false,
    this.drawerTitle = 'Dashboard',
    this.selectedDrawerKey = 'home',
  });

  AppState copyWith({
    String? leaseId,
    String? unitId,
    String? communityId,
    DateTime? leaseStartDate,
    bool? hasActiveLease,
    String? drawerTitle,
    String? selectedDrawerKey,
    bool clearLeaseContext = false,
  }) {
    return AppState(
      leaseId: clearLeaseContext ? null : leaseId ?? this.leaseId,
      unitId: clearLeaseContext ? null : unitId ?? this.unitId,
      communityId: clearLeaseContext ? null : communityId ?? this.communityId,
      leaseStartDate: clearLeaseContext
          ? null
          : leaseStartDate ?? this.leaseStartDate,
      hasActiveLease: clearLeaseContext
          ? false
          : hasActiveLease ?? this.hasActiveLease,
      drawerTitle: drawerTitle ?? this.drawerTitle,
      selectedDrawerKey: selectedDrawerKey ?? this.selectedDrawerKey,
    );
  }
}
