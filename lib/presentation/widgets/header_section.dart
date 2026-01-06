import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/constants/app_spacing.dart';
import 'status_badge.dart';

/// Header section displaying completion status, title, date, and share action.
class HeaderSection extends StatelessWidget {
  final bool isCompleted;
  final String title;
  final String date;
  final VoidCallback? onShare;

  const HeaderSection({
    super.key,
    required this.isCompleted,
    required this.title,
    required this.date,
    this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (isCompleted) const StatusBadge(isCompleted: true),
              if (onShare != null)
                IconButton(
                  onPressed: onShare,
                  icon: const Icon(
                    Icons.ios_share,
                    color: AppColors.textSecondary,
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(title, style: AppTextStyles.heading1),
          const SizedBox(height: AppSpacing.xs),
          Text(date, style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}

