import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wine_bubbles_now/core/routes.dart';
import 'package:wine_bubbles_now/features/cart/cart_provider.dart';
import 'package:wine_bubbles_now/features/home/blog_screen.dart';
import 'package:wine_bubbles_now/features/home/categories_screen.dart';
import 'package:wine_bubbles_now/features/home/more_screen.dart';
import 'package:wine_bubbles_now/features/home/quick_access_button.dart';
import 'package:wine_bubbles_now/features/home/category_chip.dart';
import 'package:wine_bubbles_now/features/wines/wines.dart'; // for mockWines
import 'package:wine_bubbles_now/features/wines/wine_detail_screen.dart'; // WineDetailScreen
import 'package:wine_bubbles_now/data/models/wine.dart';

// Import the new AllWinesScreen we created
import 'package:wine_bubbles_now/features/wines/all_wines_screen.dart';

const _kBg = Color(0xFF0F0F0F);
const _kPrimary = Color(0xFF7A0026);
const _kAccent = Color(0xFFD8C09D);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _bannerPageCtrl = PageController(viewportFraction: 0.9);
  final PageController _blogPageCtrl = PageController(viewportFraction: 0.9);

  int _currBannerPage = 0;
  int _currBlogPage = 0;
  Timer? _bannerTicker;
  Timer? _blogTicker;
  int _currentNavIndex = 0;

  late final List<Widget> _navScreens;

  final String userId = 'exampleUserId123'; // Replace with actual user id from auth

  // Safely get featured wines, fallback to empty list if null
  List<Wine> get featuredWines =>
      mockWines?.where((wine) => wine.isFeatured).toList() ?? [];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();

    _navScreens = [
      HomeContent(
        bannerController: _bannerPageCtrl,
        blogController: _blogPageCtrl,
        onBannerPageChanged: (i) => setState(() => _currBannerPage = i),
        onBlogPageChanged: (i) => setState(() => _currBlogPage = i),
        currBannerPage: _currBannerPage,
        currBlogPage: _currBlogPage,
        launchUrl: _launchUrl,
        featuredWines: featuredWines,
        userId: userId,

      ),
      const AllWinesScreen(), // <-- updated from CategoriesScreen to AllWinesScreen
      Container(), // Bookings handled separately via navigation
      const BlogScreen(),
      const MoreScreen(),
    ];
  }

  void _startAutoScroll() {
    _bannerTicker = Timer.periodic(const Duration(seconds: 4), (_) {
      if (_bannerPageCtrl.hasClients) {
        final nextPage = _currBannerPage + 1;
        if (nextPage >= (featuredWines.length > 0 ? featuredWines.length : 2)) {
          _bannerPageCtrl.animateToPage(
            0,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
          );
          setState(() => _currBannerPage = 0);
        } else {
          _bannerPageCtrl.nextPage(
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
          );
          setState(() => _currBannerPage = nextPage);
        }
      }
    });

    _blogTicker = Timer.periodic(const Duration(seconds: 6), (_) {
      if (_blogPageCtrl.hasClients) {
        final nextPage = _currBlogPage + 1;
        if (nextPage >= 3) {
          _blogPageCtrl.animateToPage(
            0,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
          );
          setState(() => _currBlogPage = 0);
        } else {
          _blogPageCtrl.nextPage(
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
          );
          setState(() => _currBlogPage = nextPage);
        }
      }
    });
  }

  @override
  void dispose() {
    _bannerTicker?.cancel();
    _blogTicker?.cancel();
    _bannerPageCtrl.dispose();
    _blogPageCtrl.dispose();
    super.dispose();
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _onNavItemTapped(int index) {
    if (index == 2) {
      // Navigate to Bookings screen for African Wine Bar, pass userId
      Navigator.pushNamed(
        context,
        AppRoutes.booking,
        arguments: {'userId': userId},
      );
    } else {
      setState(() {
        _currentNavIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kPrimary,
        elevation: 0,
        title: const Text(
          'Wine & Bubbles Now',
          style: TextStyle(
            color: _kAccent,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          Consumer(builder: (context, ref, _) {
            // Sum all quantities in the cart
            final totalCartItems = ref.watch(cartProvider).fold<int>(
              0,
                  (sum, item) => sum + item.quantity,
            );

            return Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart_outlined, size: 24, color: _kAccent),
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
                ),
                if (totalCartItems > 0)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        totalCartItems.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            );
          }),
          IconButton(
            icon: const Icon(Icons.person, color: _kAccent),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.profile),
          ),
        ],

      ),
      body: _navScreens[_currentNavIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentNavIndex,
        onTap: _onNavItemTapped,
        backgroundColor: _kBg,
        selectedItemColor: _kAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.wine_bar_rounded), label: 'Wines'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Bookings'),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Blog'),
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: 'More'),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  final PageController bannerController;
  final PageController blogController;
  final void Function(int) onBannerPageChanged;
  final void Function(int) onBlogPageChanged;
  final int currBannerPage;
  final int currBlogPage;
  final void Function(String url) launchUrl;
  final List<Wine> featuredWines;
  final String userId;

  const HomeContent({
    super.key,
    required this.bannerController,
    required this.blogController,
    required this.onBannerPageChanged,
    required this.onBlogPageChanged,
    required this.currBannerPage,
    required this.currBlogPage,
    required this.launchUrl,
    required this.featuredWines,
    required this.userId,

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
    final bannerCount = featuredWines.isNotEmpty ? featuredWines.length : 2;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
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
                      style: TextStyle(color: _kAccent, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Banner Carousel (Featured Wines)
          SizedBox(
            height: 240,
            child: PageView.builder(
              controller: bannerController,
              onPageChanged: onBannerPageChanged,
              itemCount: bannerCount,
              itemBuilder: (context, index) {
                if (featuredWines.isNotEmpty && index < featuredWines.length) {
                  final wine = featuredWines[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ContentCard(
                      title: wine.name,
                      subtitle: 'From R${wine.price.toStringAsFixed(2)}',
                      imagePath: wine.imageUrl,
                      imageHeight: 160,
                      imageFit: BoxFit.contain,
                      onTap: () {
                        // Navigate to WineDetailScreen passing the wine
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WineDetailScreen(wine: wine),
                          ),
                        );
                      },
                    ),
                  );
                } else {
                  // Fallback banners if no featured wines present
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ContentCard(
                      title: index == 0 ? 'Wine of the Week' : 'From African Wine Bar',
                      subtitle: index == 0 ? 'From R250.00' : 'Premium selections',
                      imagePath: index == 0
                          ? 'assets/wines/breakfast/balnc_bottle.png'
                          : 'assets/wines/breakfast/moet_and_chandon_nectar_imperial.webp',
                      imageHeight: 160,
                      imageFit: BoxFit.contain,
                      onTap: () => Navigator.pushNamed(
                        context,
                        index == 0 ? AppRoutes.featuredWines : AppRoutes.categoryWines,
                        arguments: index == 0 ? null : {'categoryId': 'wine-bar'},
                      ),
                    ),
                  );
                }
              },
            ),
          ),
          const SizedBox(height: 8),
          _buildPageIndicator(count: bannerCount, current: currBannerPage),
          const SizedBox(height: 16),

          // Quick Access Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                QuickAccessButton(
                  icon: Icons.fastfood,
                  label: 'Pairings',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.add_on_list_screen),
                ),
                const SizedBox(width: 8),
                QuickAccessButton(
                  icon: Icons.wine_bar,
                  label: 'Book a\nWine Bar',
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.booking,
                    arguments: {'userId': userId},
                  ),
                ),
                const SizedBox(width: 8),
                QuickAccessButton(
                  icon: Icons.location_on,
                  label: 'Tastings\nNear Me',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.wineFarms),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Categories Grid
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
              children: const [
                CategoryChip(label: 'Breakfast Wines', image: 'assets/categories/breakfast_wines.png'),
                CategoryChip(label: 'Lunch Wines', image: 'assets/categories/lunch_wines.png'),
                CategoryChip(label: 'Dinner Wines', image: 'assets/categories/dinner_wines.png'),
                CategoryChip(label: 'Gifting Wines', image: 'assets/categories/gifting_wines.png'),
                CategoryChip(label: 'Event Wines', image: 'assets/categories/event_wines.png'),
                CategoryChip(label: 'Wine Cases', image: 'assets/categories/wine_cases.png'),
              ],
            ),
          ),

          // Blog Carousel (images cover fully)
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
            height: 280,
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
                    imageFit: BoxFit.cover,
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
  final BoxFit imageFit;

  const ContentCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.onTap,
    this.imageHeight,
    this.imageFit = BoxFit.contain,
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
                  fit: imageFit,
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
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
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

/// ----------------------------
/// Below is the new AllWinesScreen widget.
/// ----------------------------

class AllWinesScreen extends StatelessWidget {
  const AllWinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7A0026),
        title: const Text(
          'All Wines',
          style: TextStyle(color: Color(0xFFD8C09D), fontWeight: FontWeight.bold),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockWines.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          final wine = mockWines[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => WineDetailScreen(wine: wine)),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                      child: Image.asset(
                        wine.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.grey[800],
                          child: const Icon(Icons.wine_bar, color: Colors.white, size: 40),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Text(
                          wine.name,
                          style: const TextStyle(color: Color(0xFFD8C09D)),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'R${wine.price.toStringAsFixed(2)}',
                          style: const TextStyle(color: Color(0xFFD8C09D)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
