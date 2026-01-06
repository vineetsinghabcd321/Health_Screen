import 'package:flutter/foundation.dart';
import 'health_metric.dart';

/// Represents a completed health measurement session.
@immutable
class HealthSession {
  final String title;
  final DateTime completedAt;
  final bool isCompleted;
  final HealthMetric heartRate;
  final HealthMetric spO2;
  final StressMetric stressLevel;

  const HealthSession({
    required this.title,
    required this.completedAt,
    required this.isCompleted,
    required this.heartRate,
    required this.spO2,
    required this.stressLevel,
  });

  /// Formatted date string for display.
  String get formattedDate {
    final day = completedAt.day.toString().padLeft(2, '0');
    final month = _monthName(completedAt.month);
    final hour = completedAt.hour;
    final minute = completedAt.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'pm' : 'am';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$day $month, $displayHour:$minute$period';
  }

  String _monthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }

  /// Sample data for demonstration.
  static HealthSession get sample {
    return HealthSession(
      title: 'You did good!',
      completedAt: DateTime(2024, 7, 5, 12, 30),
      isCompleted: true,
      heartRate: HealthMetric.withAutoCalculation(
        title: 'Heart Rate',
        beforeValue: 100,
        afterValue: 95,
        unit: 'bpm',
        lowerIsBetter: true,
      ),
      spO2: HealthMetric.withAutoCalculation(
        title: 'SpO2',
        beforeValue: 100,
        afterValue: 97,
        unit: '%',
        lowerIsBetter: false,
      ),
      stressLevel: const StressMetric(
        title: 'Stress Level',
        relaxationIndex: 100,
        status: StressStatus.stressed,
        progressValue: 0.3,
      ),
    );
  }
}

