import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// A badge widget that displays completion status.
class StatusBadge extends StatelessWidget {
  final bool isCompleted;
  final String label;

  const StatusBadge({
    super.key,
    required this.isCompleted,
    this.label = 'Completed',
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: const BoxDecoration(
            color: AppColors.success,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.check,
            color: Colors.white,
            size: 12,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.success,
          ),
        ),
      ],
    );
  }
}

