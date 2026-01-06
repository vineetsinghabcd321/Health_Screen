/// Centralized asset path constants to avoid hardcoded strings.
/// All asset references should use these constants.
abstract final class AssetPaths {
  static const String _iconsBase = 'assets/icons';
  static const String _imagesBase = 'assets/images';

  // Icons
  static const String brainIcon = '$_iconsBase/bx_bx-brain.png';
  static const String heartIcon = '$_iconsBase/ri_heart-pulse-line.png';
  static const String lungsIcon = '$_iconsBase/tabler_lungs.png';

  // Body images
  static const String bodyWithPinkHeart = '$_imagesBase/full_body_with_pink_heart.png';
  static const String bodyWithoutPinkHeart = '$_imagesBase/full_body_without_pink_heart.png';

  // Organ images
  static const String brownBrain = '$_imagesBase/brown_brain.png';
  static const String pinkBrain = '$_imagesBase/pink_brain.png';
  static const String heart = '$_imagesBase/heart.png';
  static const String heartAlt = '$_imagesBase/heart 3.png';
  static const String lungs = '$_imagesBase/lungs.png';
}

