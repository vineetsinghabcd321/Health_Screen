import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/constants/app_spacing.dart';
import '../../domain/models/health_metric.dart';

/// Card widget displaying stress level with relaxation index.
class StressCard extends StatelessWidget {
  final StressMetric metric;
  final VoidCallback? onChartTap;
  final VoidCallback? onInfoTap;

  const StressCard({
    super.key,
    required this.metric,
    this.onChartTap,
    this.onInfoTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color: AppColors.selectionBorder,
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: AppSpacing.md),
          _buildContent(),
          const SizedBox(height: AppSpacing.md),
          _buildProgressBar(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(metric.title, style: AppTextStyles.cardTitle),
        Row(
          children: [
            GestureDetector(
              onTap: onChartTap,
              child: const Icon(
                Icons.trending_up,
                color: AppColors.textMuted,
                size: 20,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            GestureDetector(
              onTap: onInfoTap,
              child: const Icon(
                Icons.info_outline,
                color: AppColors.textMuted,
                size: 20,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Relaxation Index', style: AppTextStyles.metricLabel),
            const SizedBox(height: AppSpacing.xs),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  metric.relaxationIndex.toString(),
                  style: AppTextStyles.metricValue,
                ),
                const SizedBox(width: 2),
                const Text('%', style: AppTextStyles.metricUnit),
              ],
            ),
          ],
        ),
        Text(
          metric.status.displayText,
          style: AppTextStyles.statusWarning,
        ),
      ],
    );
  }

  Widget _buildProgressBar() {
    return Container(
      height: 8,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: metric.progressValue,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.stressedStatus,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
        ),
      ),
    );
  }
}

