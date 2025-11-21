import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter/material.dart';

class AppImageCache extends CacheManager {
  static const key = 'app_image_cache';
  AppImageCache()
      : super(Config(
    key,
    stalePeriod: const Duration(days: 14),
    maxNrOfCacheObjects: 500,
  ));
}

class SafeNetImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Map<String, String>? extraHeaders;
  final int? memWidth;
  final int? memHeight;
  final Widget? placeholder;
  final Widget? error;

  const SafeNetImage(
      this.url, {
        super.key,
        this.width,
        this.height,
        this.fit = BoxFit.cover,
        this.borderRadius,
        this.extraHeaders,
        this.memWidth,
        this.memHeight,
        this.placeholder,
        this.error,
      });

  @override
  Widget build(BuildContext context) {
    final img = CachedNetworkImage(
      imageUrl: url,
      cacheManager: AppImageCache(),
      width: width,
      height: height,
      fit: fit,
      memCacheWidth: memWidth ?? _safeMem(width),
      memCacheHeight: memHeight ?? _safeMem(height),
      httpHeaders: {
        'Accept-Encoding': 'identity',
        if (extraHeaders != null) ...extraHeaders!,
      },
      placeholder: (_, __) =>
      placeholder ??
          const Center(
            child: SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
      errorWidget: (_, __, ___) =>
      error ??
          const Icon(Icons.broken_image),
    );

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: img);
    }
    return img;
  }

  int? _safeMem(double? size) {
    if (size == null || size.isNaN || size.isInfinite) return null;
    final ratio = WidgetsBinding.instance.window.devicePixelRatio;
    final scaled = size * ratio;
    if (scaled.isNaN || scaled.isInfinite) return null;
    return scaled.round().clamp(64, 1024);
  }

}
