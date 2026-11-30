import 'package:flutter/material.dart';
import 'package:naseem/core/core.dart';

import '../../../../core/widgets/status_tag.dart';
import '../../../auth/core/model/profile.dart';

class ManagerCard extends StatelessWidget {
  final Profile manager;
  final int index;
  final bool isActive;

  const ManagerCard({
    super.key,
    required this.manager,
    required this.index,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final name = manager.name.trim().isNotEmpty
        ? manager.name.trim()
        : 'Unknown Manager';

    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(top: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: context.surface.withValues(alpha: 0.5),
          width: 1.0,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: AppColorScheme.backgroundColor(index),
            child: Icon(
              Icons.person_outline,
              color: AppColorScheme.iconColor(index),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: context.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (isActive)
                      const StatusTag(status: 'Active', color: Colors.green)
                    else
                      const StatusTag(status: 'Inactive', color: Colors.grey),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.email_outlined,
                      size: 15,
                      color: context.secondary.withValues(alpha: 0.65),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        manager.email,
                        style: context.bodyMedium?.copyWith(
                          color: context.secondary.withValues(alpha: 0.75),
                        ),
                      ),
                    ),
                  ],
                ),
                if (manager.phone?.isNotEmpty == true) ...[
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(
                        Icons.phone_outlined,
                        size: 15,
                        color: context.secondary.withValues(alpha: 0.65),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        manager.phone!,
                        style: context.bodyMedium?.copyWith(
                          color: context.secondary.withValues(alpha: 0.75),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
