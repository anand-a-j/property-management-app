import 'package:bloc/bloc.dart';
import 'package:naseem/core/enum/user_role.dart';

part 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(const AppState());

  void setDrawerTitle(String title) {
    emit(state.copyWith(drawerTitle: title));
  }

  void selectDrawerItem({required String key, required String title}) {
    emit(state.copyWith(selectedDrawerKey: key, drawerTitle: title));
  }

  void resetDrawerForRole(UserRole? role) {
    final defaultTitle = switch (role) {
      UserRole.manager => 'Dashboard',
      UserRole.resident => 'Home',
      UserRole.security => 'Security',
      UserRole.maintenance => 'Maintenance',
      UserRole.platformAdmin => 'Platform Admin',
      null => 'Dashboard',
    };

    emit(
      state.copyWith(
        selectedDrawerKey: 'home',
        drawerTitle: defaultTitle,
      ),
    );
  }

  void setResidentLeaseContext({
    required String leaseId,
    required String unitId,
    required String communityId,
    required DateTime leaseStartDate,
    required bool hasActiveLease,
  }) {
    emit(
      state.copyWith(
        leaseId: leaseId,
        unitId: unitId,
        communityId: communityId,
        leaseStartDate: leaseStartDate,
        hasActiveLease: hasActiveLease,
      ),
    );
  }

  void clearResidentLeaseContext() {
    emit(state.copyWith(clearLeaseContext: true));
  }

  void resetAll() {
    emit(const AppState());
  }
}
