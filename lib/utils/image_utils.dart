// lib/utils/image_utils.dart
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ImageUtils {
  static Widget networkImage(
    String url, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    Widget? placeholder,
    Widget? errorWidget,
    BorderRadius? borderRadius,
  }) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: CachedNetworkImage(
        imageUrl: url,
        width: width,
        height: height,
        fit: fit,
        placeholder: (context, url) =>
            placeholder ?? const Center(child: CircularProgressIndicator()),
        errorWidget: (context, url, error) =>
            errorWidget ?? const Icon(Icons.error),
      ),
    );
  }

  static Widget assetImage(
    String path, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    Color? color,
    BorderRadius? borderRadius,
  }) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: Image.asset(
        path,
        width: width,
        height: height,
        fit: fit,
        color: color,
      ),
    );
  }

  static Widget circleAvatar({
    String? imageUrl,
    String? assetImagePath,
    String? initials,
    double radius = 20,
    Color? backgroundColor,
    Color? textColor,
  }) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor ?? Colors.grey.shade300,
      foregroundColor: textColor ?? Colors.black,
      backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
      child: _getAvatarChild(imageUrl, assetImagePath, initials),
    );
  }

  static Widget _getAvatarChild(
    String? imageUrl,
    String? assetImagePath,
    String? initials,
  ) {
    if (imageUrl != null) return Container();
    if (assetImagePath != null) {
      return assetImage(assetImagePath);
    }
    return Text(initials ?? '?');
  }

  static Widget placeholder({
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    BorderRadius? borderRadius,
  }) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: Container(
        width: width,
        height: height,
        color: Colors.grey.shade300,
        child: const Icon(Icons.image, color: Colors.grey),
      ),
    );
  }
}