import 'package:flutter/material.dart';
import '../../models/shift.dart';
import '../../core/constants/app_colors.dart';

class ShiftCard extends StatelessWidget {
  final Shift shift;
  const ShiftCard({super.key, required this.shift});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.card,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: ListTile(
        leading: const Icon(Icons.schedule, color: AppColors.accent),
        title: Text(
          shift.time,
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
        ),
        subtitle: Text(
          '${shift.employee} • ${shift.role}',
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
      ),
    );
  }
}
