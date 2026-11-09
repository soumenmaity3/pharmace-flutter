import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pharmace/Frontend/Employees/model/employee_model.dart';
import 'package:pharmace/Frontend/theme/app_colors.dart';
import 'package:pharmace/Provider/employee_provider.dart';
import 'package:pharmace/Provider/owner_provider.dart';

import '../../../Backend/model/Output/emp_invite.dart';

class EmployeeListWidget extends ConsumerWidget {
  const EmployeeListWidget({super.key, required this.employeeId, this.onTap});

  final String employeeId;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final owner = ref.watch(ownerProvider).value;
    EmployeeModel employeeItem = ref
        .watch(employeeProvider)
        .allEmployee
        .firstWhere((item) => item.id == employeeId);

    final bool isOwner =
        owner != null &&
        (owner.email.trim().toLowerCase() ==
                employeeItem.email.trim().toLowerCase() ||
            owner.name.trim().toLowerCase() ==
                employeeItem.name.trim().toLowerCase());
    final bool isActive = employeeItem.isActive;

    final String role;
    final Color roleColor;

    if (employeeItem.roleEnum == RoleEmp.pharmacist) {
      role = 'Pharmacist';
      roleColor = AppColors.pharmacistForeground;
    } else if (employeeItem.roleEnum == RoleEmp.manager) {
      role = 'Manager';
      roleColor = AppColors.managerForeground;
    } else if (employeeItem.roleEnum == RoleEmp.cashier) {
      role = 'Cashier';
      roleColor = AppColors.cashierForeground;
    } else {
      role = 'Staff';
      roleColor = AppColors.staffForeground;
    }

    return InkWell(
      onTap: onTap,
      child: Opacity(
        opacity: isActive ? 1.0 : 0.7,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Avatar with status indicator
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isOwner
                          ? AppColors.primary.withValues(alpha: 0.18)
                          : (isActive
                                ? AppColors.successDark.withValues(alpha: 0.2)
                                : AppColors.disabled.withValues(alpha: 0.2)),
                      border: Border.all(
                        color: isOwner
                            ? AppColors.primary
                            : (isActive
                                  ? AppColors.success.withValues(alpha: 0.4)
                                  : AppColors.disabled.withValues(alpha: 0.4)),
                        width: 1.5,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        getInitials(employeeItem.name),
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: isOwner
                              ? AppColors.primary
                              : (isActive ? null : AppColors.disabledDark),
                          fontWeight: isOwner ? FontWeight.bold : null,
                        ),
                      ),
                    ),
                  ),

                  // Active / Inactive Status Dot Indicator
                  Positioned(
                    top: -1,
                    right: -1,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: isActive ? AppColors.success : AppColors.error,
                        shape: BoxShape.circle,
                        border: Border.all(color: theme.cardColor, width: 2),
                      ),
                    ),
                  ),

                  if (isOwner)
                    Positioned(
                      bottom: -2,
                      right: -2,
                      child: Container(
                        padding: const EdgeInsets.all(2.5),
                        decoration: BoxDecoration(
                          color: AppColors.gold,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.cardColor,
                            width: 1.5,
                          ),
                        ),
                        child: const Icon(
                          Icons.shield,
                          size: 9,
                          color: Colors.white,
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(width: 12),

              // Employee information
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            employeeItem.name,
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: isActive
                                  ? null
                                  : (theme.brightness == Brightness.dark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.lightTextSecondary),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (isOwner) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.gold.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'Owner',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: AppColors.gold,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),

                    const SizedBox(height: 5),

                    Text(
                      employeeItem.email,
                      style: theme.textTheme.labelMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // Role & Active/Inactive Status Badge
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    role,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isActive ? roleColor : AppColors.disabled,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppColors.success.withValues(alpha: 0.12)
                          : AppColors.error.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isActive
                                ? AppColors.success
                                : AppColors.error,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isActive ? 'Active' : 'Inactive',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: isActive
                                ? AppColors.success
                                : AppColors.error,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String getInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));

    if (parts.isEmpty || parts.first.isEmpty) {
      return '';
    }

    if (parts.length == 1) {
      return parts.first[0].toUpperCase();
    }

    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}
