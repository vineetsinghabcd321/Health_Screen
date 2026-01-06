import 'package:flutter/material.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/constants/app_spacing.dart';

/// Skip button widget with underline text style.
class SkipButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String text;

  const SkipButton({
    super.key,
    this.onTap,
    this.text = 'Skip',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: GestureDetector(
        onTap: onTap,
        child: Text(text, style: AppTextStyles.buttonText),
      ),
    );
  }
}

