// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsDataGen {
  const $AssetsDataGen();

  /// File path: assets/data/countries.json
  String get countries => 'assets/data/countries.json';

  /// List of all assets
  List<String> get values => [countries];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/demo_image.png
  AssetGenImage get demoImage =>
      const AssetGenImage('assets/images/demo_image.png');

  /// File path: assets/images/google_logo.png
  AssetGenImage get googleLogo =>
      const AssetGenImage('assets/images/google_logo.png');

  /// File path: assets/images/menu_buff_jhol_momo.jpg
  AssetGenImage get menuBuffJholMomo =>
      const AssetGenImage('assets/images/menu_buff_jhol_momo.jpg');

  /// File path: assets/images/menu_chicken_burger.jpg
  AssetGenImage get menuChickenBurger =>
      const AssetGenImage('assets/images/menu_chicken_burger.jpg');

  /// File path: assets/images/menu_chicken_momo.jpg
  AssetGenImage get menuChickenMomo =>
      const AssetGenImage('assets/images/menu_chicken_momo.jpg');

  /// File path: assets/images/menu_masala_fries.jpg
  AssetGenImage get menuMasalaFries =>
      const AssetGenImage('assets/images/menu_masala_fries.jpg');

  /// File path: assets/images/menu_mint_lemonade.jpg
  AssetGenImage get menuMintLemonade =>
      const AssetGenImage('assets/images/menu_mint_lemonade.jpg');

  /// File path: assets/images/menu_veg_pizza.jpg
  AssetGenImage get menuVegPizza =>
      const AssetGenImage('assets/images/menu_veg_pizza.jpg');

  /// List of all assets
  List<AssetGenImage> get values => [
    demoImage,
    googleLogo,
    menuBuffJholMomo,
    menuChickenBurger,
    menuChickenMomo,
    menuMasalaFries,
    menuMintLemonade,
    menuVegPizza,
  ];
}

class $AssetsLogoGen {
  const $AssetsLogoGen();

  /// File path: assets/logo/applogo.png
  AssetGenImage get applogo => const AssetGenImage('assets/logo/applogo.png');

  /// File path: assets/logo/restro_logo.jpg
  AssetGenImage get restroLogo =>
      const AssetGenImage('assets/logo/restro_logo.jpg');

  /// List of all assets
  List<AssetGenImage> get values => [applogo, restroLogo];
}

class $AssetsLottieGen {
  const $AssetsLottieGen();

  /// File path: assets/lottie/loading.json
  String get loading => 'assets/lottie/loading.json';

  /// List of all assets
  List<String> get values => [loading];
}

class $AssetsOnboardingGen {
  const $AssetsOnboardingGen();

  /// File path: assets/onboarding/onboarding1.png
  AssetGenImage get onboarding1 =>
      const AssetGenImage('assets/onboarding/onboarding1.png');

  /// File path: assets/onboarding/onboarding2.png
  AssetGenImage get onboarding2 =>
      const AssetGenImage('assets/onboarding/onboarding2.png');

  /// File path: assets/onboarding/onboarding3.png
  AssetGenImage get onboarding3 =>
      const AssetGenImage('assets/onboarding/onboarding3.png');

  /// List of all assets
  List<AssetGenImage> get values => [onboarding1, onboarding2, onboarding3];
}

abstract final class Assets {
  static const String aEnv = '.env';
  static const $AssetsDataGen data = $AssetsDataGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsLogoGen logo = $AssetsLogoGen();
  static const $AssetsLottieGen lottie = $AssetsLottieGen();
  static const $AssetsOnboardingGen onboarding = $AssetsOnboardingGen();

  /// List of all assets
  static List<String> get values => [aEnv];
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
