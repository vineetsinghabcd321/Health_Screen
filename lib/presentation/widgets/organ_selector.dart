import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../domain/models/organ_type.dart';

/// Widget for selecting between different organ views.
class OrganSelector extends StatelessWidget {
  final OrganType selectedOrgan;
  final ValueChanged<OrganType> onOrganSelected;

  const OrganSelector({
    super.key,
    required this.selectedOrgan,
    required this.onOrganSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCircular),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: OrganType.values.map((organ) {
          return _OrganButton(
            organ: organ,
            isSelected: organ == selectedOrgan,
            onTap: () => onOrganSelected(organ),
          );
        }).toList(),
      ),
    );
  }
}

class _OrganButton extends StatelessWidget {
  final OrganType organ;
  final bool isSelected;
  final VoidCallback onTap;

  const _OrganButton({
    required this.organ,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryLight : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: _buildIcon(),
      ),
    );
  }

  Widget _buildIcon() {
    final icon = Image.asset(
      organ.iconPath,
      width: 24,
      height: 24,
    );

    if (isSelected) {
      return icon;
    }

    // Apply grayscale filter for inactive icons
    return ColorFiltered(
      colorFilter: const ColorFilter.matrix(<double>[
        0.2126, 0.7152, 0.0722, 0, 0,
        0.2126, 0.7152, 0.0722, 0, 0,
        0.2126, 0.7152, 0.0722, 0, 0,
        0,      0,      0,      1, 0,
      ]),
      child: icon,
    );
  }
}

