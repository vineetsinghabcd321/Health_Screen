import '../../core/constants/asset_paths.dart';

/// Represents the different organ types that can be selected in the health view.
enum OrganType {
  brain,
  heart,
  lungs;

  /// Returns the icon asset path for this organ type.
  String get iconPath {
    return switch (this) {
      OrganType.brain => AssetPaths.brainIcon,
      OrganType.heart => AssetPaths.heartIcon,
      OrganType.lungs => AssetPaths.lungsIcon,
    };
  }

  /// Returns the display name for this organ type.
  String get displayName {
    return switch (this) {
      OrganType.brain => 'Brain',
      OrganType.heart => 'Heart',
      OrganType.lungs => 'Lungs',
    };
  }
}

