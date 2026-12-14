import 'package:cached_network_image/cached_network_image.dart';
import 'package:characters/characters.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import 'app_image_config.dart';

export 'app_image_config.dart';

class AppCachedNetworkImage extends StatefulWidget {
  const AppCachedNetworkImage({
    super.key,
    this.imageUrl,
    this.config = const AppImageConfig(),
    this.userName,
    this.fallbackAsset,
    this.fallbackWidget,
    this.onTap,
    this.onImageLoaded,
    this.onImageError,
    this.semanticLabel,
    this.excludeFromSemantics = false,
  });

  final String? imageUrl;
  final AppImageConfig config;

  final String? userName;
  final String? fallbackAsset;
  final Widget? fallbackWidget;

  final VoidCallback? onTap;
  final VoidCallback? onImageLoaded;
  final void Function(Object error)? onImageError;

  final String? semanticLabel;
  final bool excludeFromSemantics;

  @override
  State<AppCachedNetworkImage> createState() => _AppCachedNetworkImageState();
}

class _AppCachedNetworkImageState extends State<AppCachedNetworkImage> {
  bool _loadedNotified = false;
  bool _errorNotified = false;

  bool get _hasUrl => widget.imageUrl?.trim().isNotEmpty ?? false;

  @override
  void didUpdateWidget(covariant AppCachedNetworkImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUrl != widget.imageUrl) {
      _loadedNotified = false;
      _errorNotified = false;
    }
  }

  // Callbacks fire once per URL, after the frame, never during build.
  void _notifyLoaded() {
    if (_loadedNotified || widget.onImageLoaded == null) return;
    _loadedNotified = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onImageLoaded?.call();
    });
  }

  void _notifyError(Object error) {
    if (_errorNotified || widget.onImageError == null) return;
    _errorNotified = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onImageError?.call(error);
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppImageConfig config = widget.config;

    Widget content = _hasUrl
        ? _buildNetworkImage(context, config)
        : _buildFallback(context, config);

    if (config.borderRadius != null) {
      content = ClipRRect(borderRadius: config.borderRadius!, child: content);
    }

    // Single place where size + decoration are applied.
    // Container (not DecoratedBox) so the border width is respected.
    Widget result = Container(
      width: config.width?.w,
      height: config.height?.h,
      decoration: BoxDecoration(
        borderRadius: config.borderRadius,
        boxShadow: config.boxShadow,
        border: config.border,
      ),
      child: content,
    );

    if (widget.onTap != null) {
      result = GestureDetector(onTap: widget.onTap, child: result);
    }

    if (!widget.excludeFromSemantics) {
      result = Semantics(label: widget.semanticLabel ?? 'Image', image: true, child: result);
    }

    return result;
  }

  Widget _buildNetworkImage(BuildContext context, AppImageConfig config) {
    return CachedNetworkImage(
      imageUrl: widget.imageUrl!,
      memCacheWidth: config.cache.memCacheWidth,
      memCacheHeight: config.cache.memCacheHeight,
      maxWidthDiskCache: config.cache.maxWidthDiskCache,
      maxHeightDiskCache: config.cache.maxHeightDiskCache,
      fadeInDuration: config.fade.inDuration,
      fadeOutDuration: config.fade.outDuration,
      fadeInCurve: config.fade.inCurve,
      fadeOutCurve: config.fade.outCurve,
      useOldImageOnUrlChange: config.fade.useOldImageOnUrlChange,
      imageBuilder: (context, imageProvider) {
        _notifyLoaded();
        return DecoratedBox(
          decoration: BoxDecoration(
            color: config.backgroundColor,
            image: DecorationImage(
              image: imageProvider,
              fit: config.fit,
              alignment: config.alignment,
            ),
          ),
        );
      },
      placeholder: config.loading.show ? (context, url) => _buildLoading(context, config) : null,
      errorWidget: (context, url, error) {
        _notifyError(error);
        return config.error.show ? _buildFallback(context, config) : const SizedBox.shrink();
      },
    );
  }

  Widget _buildLoading(BuildContext context, AppImageConfig config) {
    final loading = config.loading;
    if (loading.widget != null) return loading.widget!;

    final ColorScheme colors = Theme.of(context).colorScheme;
    return ColoredBox(
      color: loading.backgroundColor ?? colors.surfaceContainerHighest,
      child: Center(
        child: SizedBox.square(
          dimension: loading.indicatorSize.r,
          child: CircularProgressIndicator.adaptive(
            strokeWidth: loading.strokeWidth.r,
            valueColor: AlwaysStoppedAnimation<Color>(loading.indicatorColor ?? colors.primary),
          ),
        ),
      ),
    );
  }

  /// Used for both "no URL" and "load failed".
  /// Order: custom error widget → initials → asset → fallbackWidget → icon.
  Widget _buildFallback(BuildContext context, AppImageConfig config) {
    if (config.error.widget != null) return config.error.widget!;

    if (config.initials.enabled && widget.userName != null) {
      return _buildInitials(context, config);
    }

    if (widget.fallbackAsset != null) {
      return DecoratedBox(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(widget.fallbackAsset!),
            fit: config.fit,
            alignment: config.alignment,
          ),
        ),
      );
    }

    if (widget.fallbackWidget != null) return widget.fallbackWidget!;

    return _buildErrorIcon(context, config);
  }

  Widget _buildInitials(BuildContext context, AppImageConfig config) {
    final ThemeData theme = Theme.of(context);
    final AppImageInitialsConfig initials = config.initials;

    final double fontSize = config.width != null ? (config.width! / 2.5).sp : 16.sp;

    // Defaults < initials.textStyle < initials.textColor
    final TextStyle style = TextStyle(
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
      color: theme.colorScheme.primary,
    ).merge(initials.textStyle).copyWith(color: initials.textColor);

    return ColoredBox(
      color: initials.backgroundColor ?? theme.colorScheme.primary.withValues(alpha: 0.1),
      child: Center(
        child: Text(_initialsFor(widget.userName, initials.defaultInitial), style: style),
      ),
    );
  }

  Widget _buildErrorIcon(BuildContext context, AppImageConfig config) {
    final AppImageErrorConfig error = config.error;
    final ColorScheme colors = Theme.of(context).colorScheme;

    return ColoredBox(
      color: error.backgroundColor ?? colors.errorContainer,
      child: Center(
        child: Icon(
          error.icon,
          color: error.iconColor ?? colors.onErrorContainer,
          size: error.iconSize.r,
        ),
      ),
    );
  }
}

String _initialsFor(String? name, String fallback) {
  final List<String> words = (name ?? '')
      .trim()
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .toList();

  if (words.isEmpty) return fallback;

  // `characters` keeps emoji / multi-code-unit letters intact.
  final String first = words.first.characters.first;
  if (words.length == 1) return first.toUpperCase();
  return '$first${words[1].characters.first}'.toUpperCase();
}
