// lib/widgets/ad_banner_card.dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:wine_bubbles_now/data/models/ad_banner.dart';

class AdBannerCard extends StatelessWidget {
  final AdBanner banner;
  final VoidCallback onTap;
  final double height;
  final double borderRadius;

  const AdBannerCard({
    super.key,
    required this.banner,
    required this.onTap,
    this.height = 160,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: CachedNetworkImage(
            imageUrl: banner.imageUrl,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              color: Colors.grey.shade200,
            ),
            errorWidget: (context, url, error) => Container(
              color: Colors.grey.shade200,
              child: const Center(child: Icon(Icons.error)),
            ),
          ),
        ),
      ),
    );
  }
}