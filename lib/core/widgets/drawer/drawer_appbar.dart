import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/cubit/app_cubit.dart';
import '../../core.dart';

class DrawerAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DrawerAppBar({
    super.key,
    this.backgroundColor,
    this.foregroundColor,
  });

  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      buildWhen: (previous, current) =>
          previous.drawerTitle != current.drawerTitle,
      builder: (context, state) {
        return AppBar(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          iconTheme: foregroundColor != null
              ? IconThemeData(color: foregroundColor)
              : null,
          elevation: backgroundColor != null ? 0 : null,
          title: Text(
            state.drawerTitle,
            style: context.titleSmall?.copyWith(
              fontWeight:
                  foregroundColor != null ? FontWeight.w600 : FontWeight.w300,
              color: foregroundColor,
            ),
          ),
        );
      },
    );
  }
}
