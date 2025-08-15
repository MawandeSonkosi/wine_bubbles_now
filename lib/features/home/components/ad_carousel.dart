// features/home/components/ad_carousel.dart
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:wine_bubbles_now/data/models/ad_banner.dart';
import 'package:wine_bubbles_now/features/home/components/ad_banner_card.dart';

class AdCarousel extends StatefulWidget {
  final List<AdBanner> banners;
  final ValueChanged<AdBanner>? onBannerTapped;
  final double height;
  final double viewportFraction;
  final Duration autoScrollInterval;
  final bool autoScrollEnabled;

  const AdCarousel({
    super.key,
    required this.banners,
    this.onBannerTapped,
    this.height = 180,
    this.viewportFraction = 0.85,
    this.autoScrollInterval = const Duration(seconds: 5),
    this.autoScrollEnabled = true,
  });

  @override
  State<AdCarousel> createState() => _AdCarouselState();
}

class _AdCarouselState extends State<AdCarousel> {
  late PageController _pageController;
  int _currentPage = 0;
  Timer? _autoScrollTimer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: widget.viewportFraction);
    if (widget.autoScrollEnabled && widget.banners.length > 1) {
      _startAutoScroll();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _autoScrollTimer?.cancel();
    super.dispose();
  }

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(widget.autoScrollInterval, (_) {
      if (_currentPage < widget.banners.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.banners.isEmpty) return const SizedBox();

    return SizedBox(
      height: widget.height,
      child: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.banners.length,
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: AdBannerCard(
                    banner: widget.banners[index],
                    onTap: () => widget.onBannerTapped?.call(widget.banners[index]),
                    height: widget.height - 24,
                  ),
                );
              },
            ),
          ),
          if (widget.banners.length > 1) ...[
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.banners.length, (index) {
                return Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentPage == index
                        ? Theme.of(context).primaryColor
                        : Colors.grey[300],
                  ),
                );
              }),
            ),
          ],
        ],
      ),
    );
  }
}