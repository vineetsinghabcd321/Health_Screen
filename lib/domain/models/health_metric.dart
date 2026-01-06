import 'package:flutter/foundation.dart';

/// Represents a health metric with before/after comparison.
@immutable
class HealthMetric {
  final String title;
  final double beforeValue;
  final double afterValue;
  final String unit;
  final double changePercentage;
  final bool isImprovement;

  const HealthMetric({
    required this.title,
    required this.beforeValue,
    required this.afterValue,
    required this.unit,
    required this.changePercentage,
    required this.isImprovement,
  });

  /// Creates a HealthMetric and calculates the change percentage automatically.
  factory HealthMetric.withAutoCalculation({
    required String title,
    required double beforeValue,
    required double afterValue,
    required String unit,
    required bool lowerIsBetter,
  }) {
    final difference = beforeValue - afterValue;
    final percentage = (difference.abs() / beforeValue * 100).round().toDouble();
    final isImprovement = lowerIsBetter ? afterValue < beforeValue : afterValue > beforeValue;

    return HealthMetric(
      title: title,
      beforeValue: beforeValue,
      afterValue: afterValue,
      unit: unit,
      changePercentage: percentage,
      isImprovement: isImprovement,
    );
  }

  /// Formatted string for the change percentage with direction indicator.
  String get formattedChange {
    final prefix = isImprovement ? '↓' : '↑';
    return '$prefix ${changePercentage.toInt()}% ${isImprovement ? 'better' : 'worse'}';
  }
}

/// Represents stress level data with relaxation index.
@immutable
class StressMetric {
  final String title;
  final int relaxationIndex;
  final StressStatus status;
  final double progressValue;

  const StressMetric({
    required this.title,
    required this.relaxationIndex,
    required this.status,
    required this.progressValue,
  });
}

/// Stress status levels.
enum StressStatus {
  relaxed,
  normal,
  stressed;

  String get displayText {
    return switch (this) {
      StressStatus.relaxed => "You're Relaxed",
      StressStatus.normal => "You're Normal",
      StressStatus.stressed => "You're Stressed",
    };
  }
}

