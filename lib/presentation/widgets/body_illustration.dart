import 'package:flutter/material.dart';
import '../../core/constants/asset_paths.dart';
import '../../domain/models/organ_type.dart';

/// Widget displaying the human body silhouette with highlighted organs.
class BodyIllustration extends StatelessWidget {
  final OrganType selectedOrgan;
  final double height;

  const BodyIllustration({
    super.key,
    required this.selectedOrgan,
    this.height = 320,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Base body image - changes based on selected organ
          Image.asset(
            _getBodyImagePath(),
            height: height,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }

  String _getBodyImagePath() {
    // Heart selected shows body with pink heart
    // Other organs show body without pink heart
    return selectedOrgan == OrganType.heart
        ? AssetPaths.bodyWithPinkHeart
        : AssetPaths.bodyWithoutPinkHeart;
  }
}

