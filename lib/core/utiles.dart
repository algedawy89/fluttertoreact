import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'theme/app_colors.dart';

/// Helper Widget to display network or asset images cleanly across the app
class AppImage extends StatelessWidget {
  final String? imagePath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final bool isMeal;
  final Widget? placeholder;
  final Widget? errorWidget;

  const AppImage({
    super.key,
    required this.imagePath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.isMeal = false,
    this.placeholder,
    this.errorWidget,
  });

  static const String defaultMealPlaceholder = 'assets/images/alkarmoshi_placeholder.webp';
  static const String defaultAppIcon = 'assets/images/icon.webp';

  @override
  Widget build(BuildContext context) {
    Widget imageWidget = _buildRawImage(context);

    if (borderRadius != null) {
      imageWidget = ClipRRect(
        borderRadius: borderRadius!,
        child: imageWidget,
      );
    }

    return imageWidget;
  }

  Widget _buildRawImage(BuildContext context) {
    final path = imagePath?.trim();

    if (path == null || path.isEmpty) {
      return _buildFallback(context);
    }

    if (path.startsWith('http://') || path.startsWith('https://')) {
      return CachedNetworkImage(
        imageUrl: path,
        width: width,
        height: height,
        fit: fit,
        placeholder: (context, url) =>
            placeholder ?? _buildLoadingPlaceholder(context),
        errorWidget: (context, url, error) =>
            errorWidget ?? _buildFallback(context),
      );
    } else {
      return Image.asset(
        path,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) =>
            errorWidget ?? _buildFallback(context),
      );
    }
  }

  Widget _buildLoadingPlaceholder(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade200,
      child: const Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }

  Widget _buildFallback(BuildContext context) {
    if (isMeal) {
      return Image.asset(
        defaultMealPlaceholder,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => Container(
          width: width,
          height: height,
          color: AppColors.secondaryLight,
          child: Icon(
            Icons.restaurant,
            color: AppColors.primary,
            size: (height != null && height! < 60) ? 24 : 40,
          ),
        ),
      );
    }

    return Container(
      width: width,
      height: height,
      color: AppColors.primaryDark,
      child: Image.asset(
        defaultAppIcon,
        width: width,
        height: height,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => Icon(
          Icons.storefront,
          color: Colors.white,
          size: (height != null && height! < 60) ? 24 : 40,
        ),
      ),
    );
  }
}

/// Backward compatible getImage helper function
Widget getImage(
  String uri, {
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
  bool isMeal = false,
}) {
  return AppImage(
    imagePath: uri,
    width: width,
    height: height,
    fit: fit,
    isMeal: isMeal,
  );
}

