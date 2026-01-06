import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/models/organ_type.dart';
import '../../domain/models/health_session.dart';
import '../widgets/header_section.dart';
import '../widgets/body_illustration.dart';
import '../widgets/metric_card.dart';
import '../widgets/stress_card.dart';
import '../widgets/organ_selector.dart';
import '../widgets/skip_button.dart';

/// Main screen displaying health measurement results.
/// Shows different metrics based on the selected organ.
class HealthResultScreen extends StatefulWidget {
  final HealthSession session;

  const HealthResultScreen({
    super.key,
    required this.session,
  });

  @override
  State<HealthResultScreen> createState() => _HealthResultScreenState();
}

class _HealthResultScreenState extends State<HealthResultScreen> {
  OrganType _selectedOrgan = OrganType.heart;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.md),
            HeaderSection(
              isCompleted: widget.session.isCompleted,
              title: widget.session.title,
              date: widget.session.formattedDate,
              onShare: _handleShare,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: AppSpacing.md),
                    BodyIllustration(selectedOrgan: _selectedOrgan),
                    const SizedBox(height: AppSpacing.lg),
                    _buildMetricSection(),
                    const SizedBox(height: AppSpacing.lg),
                    OrganSelector(
                      selectedOrgan: _selectedOrgan,
                      onOrganSelected: _handleOrganSelection,
                    ),
                    SkipButton(onTap: _handleSkip),
                    _buildDottedLine(),
                    const SizedBox(height: AppSpacing.md),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricSection() {
    return Padding(
      padding: AppSpacing.screenPadding,
      child: _selectedOrgan == OrganType.brain
          ? StressCard(
              metric: widget.session.stressLevel,
              onChartTap: _handleChartTap,
              onInfoTap: _handleInfoTap,
            )
          : Column(
              children: [
                MetricCard(
                  metric: widget.session.heartRate,
                  onChartTap: _handleChartTap,
                  onInfoTap: _handleInfoTap,
                ),
                const SizedBox(height: AppSpacing.md),
                MetricCard(
                  metric: widget.session.spO2,
                  onChartTap: _handleChartTap,
                  onInfoTap: _handleInfoTap,
                ),
              ],
            ),
    );
  }

  Widget _buildDottedLine() {
    // Only show for brain selection as per design
    if (_selectedOrgan != OrganType.brain) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(left: AppSpacing.lg),
      child: Align(
        alignment: Alignment.centerLeft,
        child: CustomPaint(
          size: const Size(2, 60),
          painter: _DottedLinePainter(),
        ),
      ),
    );
  }

  void _handleOrganSelection(OrganType organ) {
    setState(() => _selectedOrgan = organ);
  }

  void _handleShare() {
    // Share action implementation
  }

  void _handleSkip() {
    // Skip action implementation
  }

  void _handleChartTap() {
    // Chart navigation implementation
  }

  void _handleInfoTap() {
    // Info dialog implementation
  }
}

/// Custom painter for dotted vertical line.
class _DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.textMuted
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    const dashHeight = 4.0;
    const dashSpace = 4.0;
    double startY = 0;

    while (startY < size.height) {
      canvas.drawLine(
        Offset(size.width / 2, startY),
        Offset(size.width / 2, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

