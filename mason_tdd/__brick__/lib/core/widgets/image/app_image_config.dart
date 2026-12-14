import 'package:material_ui/material_ui.dart';

/// Memory/disk cache limits. Values are in physical pixels.
class AppImageCacheConfig {
  const AppImageCacheConfig({
    this.memCacheWidth,
    this.memCacheHeight,
    this.maxWidthDiskCache,
    this.maxHeightDiskCache,
  });

  final int? memCacheWidth;
  final int? memCacheHeight;
  final int? maxWidthDiskCache;
  final int? maxHeightDiskCache;
}

class AppImageFadeConfig {
  const AppImageFadeConfig({
    this.inDuration = const Duration(milliseconds: 300),
    this.outDuration = const Duration(milliseconds: 100),
    this.inCurve = Curves.easeIn,
    this.outCurve = Curves.easeOut,
    this.useOldImageOnUrlChange = false,
  });

  final Duration inDuration;
  final Duration outDuration;
  final Curve inCurve;
  final Curve outCurve;
  final bool useOldImageOnUrlChange;
}

class AppImageLoadingConfig {
  const AppImageLoadingConfig({
    this.show = true,
    this.widget,
    this.backgroundColor,
    this.indicatorColor,
    this.indicatorSize = 24,
    this.strokeWidth = 2,
  });

  final bool show;
  final Widget? widget;
  final Color? backgroundColor;
  final Color? indicatorColor;
  final double indicatorSize;
  final double strokeWidth;
}

class AppImageErrorConfig {
  const AppImageErrorConfig({
    this.show = true,
    this.widget,
    this.icon = Icons.error_outline,
    this.iconColor,
    this.iconSize = 24,
    this.backgroundColor,
  });

  final bool show;
  final Widget? widget;
  final IconData icon;
  final Color? iconColor;
  final double iconSize;
  final Color? backgroundColor;
}

class AppImageInitialsConfig {
  const AppImageInitialsConfig({
    this.enabled = false,
    this.backgroundColor,
    this.textColor,
    this.textStyle,
    this.defaultInitial = '?',
  });

  final bool enabled;
  final Color? backgroundColor;
  final Color? textColor;
  final TextStyle? textStyle;
  final String defaultInitial;
}

/// Layout + styling for [AppCachedNetworkImage].
/// `width`/`height` are design-size values; ScreenUtil scaling is applied
/// once, inside the widget.
class AppImageConfig {
  const AppImageConfig({
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.borderRadius,
    this.backgroundColor,
    this.boxShadow,
    this.border,
    this.cache = const AppImageCacheConfig(),
    this.fade = const AppImageFadeConfig(),
    this.loading = const AppImageLoadingConfig(),
    this.error = const AppImageErrorConfig(),
    this.initials = const AppImageInitialsConfig(),
  });

  /// Circular avatar with initials fallback.
  factory AppImageConfig.avatar({double size = 40}) => AppImageConfig(
    width: size,
    height: size,
    borderRadius: BorderRadius.circular(size / 2),
    initials: const AppImageInitialsConfig(enabled: true),
  );

  /// Small rounded square.
  factory AppImageConfig.thumbnail({double size = 80}) =>
      AppImageConfig(width: size, height: size, borderRadius: BorderRadius.circular(8));

  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final List<BoxShadow>? boxShadow;
  final Border? border;

  final AppImageCacheConfig cache;
  final AppImageFadeConfig fade;
  final AppImageLoadingConfig loading;
  final AppImageErrorConfig error;
  final AppImageInitialsConfig initials;

  /// Note: passing null keeps the current value, so nullable fields
  /// (e.g. borderRadius) can't be cleared with this.
  AppImageConfig copyWith({
    double? width,
    double? height,
    BoxFit? fit,
    Alignment? alignment,
    BorderRadius? borderRadius,
    Color? backgroundColor,
    List<BoxShadow>? boxShadow,
    Border? border,
    AppImageCacheConfig? cache,
    AppImageFadeConfig? fade,
    AppImageLoadingConfig? loading,
    AppImageErrorConfig? error,
    AppImageInitialsConfig? initials,
  }) {
    return AppImageConfig(
      width: width ?? this.width,
      height: height ?? this.height,
      fit: fit ?? this.fit,
      alignment: alignment ?? this.alignment,
      borderRadius: borderRadius ?? this.borderRadius,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      boxShadow: boxShadow ?? this.boxShadow,
      border: border ?? this.border,
      cache: cache ?? this.cache,
      fade: fade ?? this.fade,
      loading: loading ?? this.loading,
      error: error ?? this.error,
      initials: initials ?? this.initials,
    );
  }
}
