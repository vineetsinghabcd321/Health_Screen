import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/constants/app_spacing.dart';
import '../../domain/models/health_metric.dart';

/// Card widget displaying a health metric with before/after comparison.
class MetricCard extends StatelessWidget {
  final HealthMetric metric;
  final VoidCallback? onChartTap;
  final VoidCallback? onInfoTap;

  const MetricCard({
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
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: AppSpacing.md),
          _buildMetricComparison(),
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

  Widget _buildMetricComparison() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildMetricValue(
          label: 'Before',
          value: metric.beforeValue.toInt().toString(),
          unit: metric.unit,
        ),
        _buildChangeIndicator(),
        _buildMetricValue(
          label: 'After',
          value: metric.afterValue.toInt().toString(),
          unit: metric.unit,
        ),
      ],
    );
  }

  Widget _buildMetricValue({
    required String label,
    required String value,
    required String unit,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.metricLabel),
        const SizedBox(height: AppSpacing.xs),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(value, style: AppTextStyles.metricValue),
            const SizedBox(width: 2),
            Text(unit, style: AppTextStyles.metricUnit),
          ],
        ),
      ],
    );
  }

  Widget _buildChangeIndicator() {
    return Text(
      metric.formattedChange,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: metric.isImprovement ? AppColors.success : AppColors.error,
      ),
    );
  }
}

