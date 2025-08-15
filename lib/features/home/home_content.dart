import 'package:flutter/material.dart';
import 'package:wine_bubbles_now/core/routes.dart';
import 'package:wine_bubbles_now/data/models/wine.dart';
import 'package:wine_bubbles_now/features/home/category_chip.dart';
import 'package:wine_bubbles_now/features/home/quick_access_button.dart';
import 'package:wine_bubbles_now/features/wines/wines.dart'; // Contains mockWines

const _kAccent = Color(0xFFD8C09D);
const _kPrimary = Color(0xFF7A0026);

class HomeContent extends StatelessWidget {
  final PageController bannerController;
  final PageController blogController;
  final void Function(int) onBannerPageChanged;
  final void Function(int) onBlogPageChanged;
  final int currBannerPage;
  final int currBlogPage;
  final void Function(String url) launchUrl;
  final Wine featuredWine;

  const HomeContent({
    super.key,
    required this.bannerController,
    required this.blogController,
    required this.onBannerPageChanged,
    required this.onBlogPageChanged,
    required this.currBannerPage,
    required this.currBlogPage,
    required this.launchUrl,
    required this.featuredWine,
  });

  Widget _buildPageIndicator({required int count, required int current}) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(count, (index) {
          return Container(
            width: 6,
            height: 6,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: current == index ? _kPrimary : _kPrimary.withOpacity(0.3),
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, AppRoutes.search),
              child: Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: _kAccent.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: _kAccent.withOpacity(0.2)),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.search, size: 20, color: _kAccent),
                    SizedBox(width: 8),
                    Text(
                      'Search wines, champagne & add-ons',
                      style: TextStyle(
                        color: _kAccent,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Banner carousel - Updated with featured wine navigation
          SizedBox(
            height: 240,
            child: PageView.builder(
              controller: bannerController,
              onPageChanged: onBannerPageChanged,
              itemCount: 2,
              itemBuilder: (context, index) {
                if (index == 0) {
                  // Featured wine card
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ContentCard(
                      title: featuredWine.name,
                      subtitle: 'R${featuredWine.price.toStringAsFixed(2)}',
                      imagePath: featuredWine.imageUrl,
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.wineDetail,
                        arguments: featuredWine,
                      ),
                      imageHeight: 160,
                    ),
                  );
                } else {
                  // Wine bar card
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ContentCard(
                      title: 'From African Wine Bar',
                      subtitle: 'Premium selections',
                      imagePath: 'assets/wines/breakfast/moet_and_chandon_nectar_imperial.webp',
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.categoryWines,
                        arguments: {'categoryId': 'wine-bar'},
                      ),
                      imageHeight: 160,
                    ),
                  );
                }
              },
            ),
          ),
          const SizedBox(height: 8),
          _buildPageIndicator(count: 2, current: currBannerPage),
          const SizedBox(height: 16),

          // Quick access buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                QuickAccessButton(
                  icon: Icons.fastfood,
                  label: 'Pairings',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.instantDelivery),
                ),
                const SizedBox(width: 8),
                QuickAccessButton(
                  icon: Icons.wine_bar,
                  label: 'Book a\nWine Bar',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.booking),
                ),
                const SizedBox(width: 8),
                QuickAccessButton(
                  icon: Icons.location_on,
                  label: 'Tastings\nNear Me',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.tastingsNearMe),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Categories grid
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Discover by Occasion',
              style: TextStyle(
                color: _kAccent,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.9,
              ),
              children: [
                CategoryChip(label: 'Breakfast Wines', image: 'assets/categories/breakfast.jpeg'),
                CategoryChip(label: 'Lunch Wines', image: 'assets/categories/lunch.jpeg'),
                CategoryChip(label: 'Dinner Wines', image: 'assets/categories/dinner.jpeg'),
                CategoryChip(label: 'Gifting Wines', image: 'assets/categories/gifting.jpg'),
                CategoryChip(label: 'Event Wines', image: 'assets/categories/events.jpeg'),
                CategoryChip(label: 'Wine Cases', image: 'assets/categories/cases.png'),
              ],
            ),
          ),

          // Blog carousel
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'From the Blog',
              style: TextStyle(
                color: _kAccent,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 240,
            child: PageView.builder(
              controller: blogController,
              onPageChanged: onBlogPageChanged,
              itemCount: 3,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: ContentCard(
                    title: [
                      'Top16 Awards — Celebrate African Diamond Winners',
                      'The Gala Dinner Experience',
                      'Wine & Art Festival Highlights'
                    ][index],
                    subtitle: 'Read more →',
                    imagePath: [
                      'assets/blogs/top16.webp',
                      'assets/blogs/gala_dinner.webp',
                      'assets/blogs/wine_art_festival.webp'
                    ][index],
                    onTap: () => launchUrl([
                      'https://theafricandiamond.co.za/blogs/Top16-Awards',
                      'https://theafricandiamond.co.za/blogs/Gala-Dinner',
                      'https://theafricandiamond.co.za/blogs/Wine_Art-Festival.html'
                    ][index]),
                    imageHeight: 160,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          _buildPageIndicator(count: 3, current: currBlogPage),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class ContentCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final VoidCallback onTap;
  final double? imageHeight;

  const ContentCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.onTap,
    this.imageHeight,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(
          minHeight: (imageHeight ?? 120) + 80,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey[900],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Image container
            Container(
              height: imageHeight ?? 120,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                color: Colors.grey[800],
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.contain,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) => Center(
                    child: Icon(
                      Icons.image_not_supported,
                      color: Colors.grey[600],
                      size: 40,
                    ),
                  ),
                ),
              ),
            ),
            // Text content
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: _kAccent,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: _kAccent.withOpacity(0.8),
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}