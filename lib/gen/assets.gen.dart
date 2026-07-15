// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsAnimationsGen {
  const $AssetsAnimationsGen();

  /// File path: assets/animations/ai_sticker_loader_clockwise.lottie
  String get aiStickerLoaderClockwise =>
      'assets/animations/ai_sticker_loader_clockwise.lottie';

  /// File path: assets/animations/simple_loading.lottie
  String get simpleLoading => 'assets/animations/simple_loading.lottie';

  /// List of all assets
  List<String> get values => [aiStickerLoaderClockwise, simpleLoading];
}

class $AssetsFontsGen {
  const $AssetsFontsGen();

  /// File path: assets/fonts/Inter_18pt-Black.ttf
  String get inter18ptBlack => 'assets/fonts/Inter_18pt-Black.ttf';

  /// File path: assets/fonts/Inter_18pt-Bold.ttf
  String get inter18ptBold => 'assets/fonts/Inter_18pt-Bold.ttf';

  /// File path: assets/fonts/Inter_18pt-ExtraBold.ttf
  String get inter18ptExtraBold => 'assets/fonts/Inter_18pt-ExtraBold.ttf';

  /// File path: assets/fonts/Inter_18pt-ExtraLight.ttf
  String get inter18ptExtraLight => 'assets/fonts/Inter_18pt-ExtraLight.ttf';

  /// File path: assets/fonts/Inter_18pt-Light.ttf
  String get inter18ptLight => 'assets/fonts/Inter_18pt-Light.ttf';

  /// File path: assets/fonts/Inter_18pt-Medium.ttf
  String get inter18ptMedium => 'assets/fonts/Inter_18pt-Medium.ttf';

  /// File path: assets/fonts/Inter_18pt-Regular.ttf
  String get inter18ptRegular => 'assets/fonts/Inter_18pt-Regular.ttf';

  /// File path: assets/fonts/Inter_18pt-Thin.ttf
  String get inter18ptThin => 'assets/fonts/Inter_18pt-Thin.ttf';

  /// List of all assets
  List<String> get values => [
    inter18ptBlack,
    inter18ptBold,
    inter18ptExtraBold,
    inter18ptExtraLight,
    inter18ptLight,
    inter18ptMedium,
    inter18ptRegular,
    inter18ptThin,
  ];
}

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/Drag Icon.svg
  String get dragIcon => 'assets/icons/Drag Icon.svg';

  /// File path: assets/icons/Edit.svg
  String get edit => 'assets/icons/Edit.svg';

  /// File path: assets/icons/Filter.svg
  String get filter => 'assets/icons/Filter.svg';

  /// File path: assets/icons/Google.svg
  String get google => 'assets/icons/Google.svg';

  /// File path: assets/icons/Heart.svg
  String get heart => 'assets/icons/Heart.svg';

  /// File path: assets/icons/Home.svg
  String get home => 'assets/icons/Home.svg';

  /// File path: assets/icons/Image.svg
  String get image => 'assets/icons/Image.svg';

  /// File path: assets/icons/Lock.svg
  String get lock => 'assets/icons/Lock.svg';

  /// File path: assets/icons/Message.svg
  String get message => 'assets/icons/Message.svg';

  /// File path: assets/icons/Notification.svg
  String get notification => 'assets/icons/Notification.svg';

  /// File path: assets/icons/Profile.svg
  String get profile => 'assets/icons/Profile.svg';

  /// File path: assets/icons/Scan.svg
  String get scan => 'assets/icons/Scan.svg';

  /// File path: assets/icons/Show.svg
  String get show => 'assets/icons/Show.svg';

  /// File path: assets/icons/Time Circle.svg
  String get timeCircle => 'assets/icons/Time Circle.svg';

  /// File path: assets/icons/add.svg
  String get add => 'assets/icons/add.svg';

  /// File path: assets/icons/arrow-ios-back-outline (1) 1.svg
  String get arrowIosBackOutline11 =>
      'assets/icons/arrow-ios-back-outline (1) 1.svg';

  /// File path: assets/icons/arrow-upward 1.svg
  String get arrowUpward1 => 'assets/icons/arrow-upward 1.svg';

  /// File path: assets/icons/check.svg
  String get check => 'assets/icons/check.svg';

  /// File path: assets/icons/close-circle.svg
  String get closeCircle => 'assets/icons/close-circle.svg';

  /// File path: assets/icons/close.svg
  String get close => 'assets/icons/close.svg';

  /// File path: assets/icons/eye-off.svg
  String get eyeOff => 'assets/icons/eye-off.svg';

  /// File path: assets/icons/eye-show.svg
  String get eyeShow => 'assets/icons/eye-show.svg';

  /// File path: assets/icons/search.svg
  String get search => 'assets/icons/search.svg';

  /// File path: assets/icons/share (4) 1.svg
  String get share41 => 'assets/icons/share (4) 1.svg';

  /// List of all assets
  List<String> get values => [
    dragIcon,
    edit,
    filter,
    google,
    heart,
    home,
    image,
    lock,
    message,
    notification,
    profile,
    scan,
    show,
    timeCircle,
    add,
    arrowIosBackOutline11,
    arrowUpward1,
    check,
    closeCircle,
    close,
    eyeOff,
    eyeShow,
    search,
    share41,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/onboarding.png
  AssetGenImage get onboarding =>
      const AssetGenImage('assets/images/onboarding.png');

  /// List of all assets
  List<AssetGenImage> get values => [onboarding];
}

abstract final class Assets {
  static const $AssetsAnimationsGen animations = $AssetsAnimationsGen();
  static const $AssetsFontsGen fonts = $AssetsFontsGen();
  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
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
