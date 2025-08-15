import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/core/routes.dart';
import 'package:wine_bubbles_now/data/models/wine.dart';
import 'package:wine_bubbles_now/features/wines/wine_provider.dart';
import 'package:wine_bubbles_now/features/cart/cart_provider.dart';

const _kPrimary = Color(0xFF7A0026); // dark red
const _kAccent = Color(0xFFE6C79C); // beige
const _kBg = Color(0xFF0F0F0F);      // black background

class WineListScreen extends ConsumerStatefulWidget {
  final String categoryName;

  const WineListScreen({super.key, required this.categoryName});

  @override
  ConsumerState<WineListScreen> createState() => _WineListScreenState();
}

class _WineListScreenState extends ConsumerState<WineListScreen> {
  String _searchQuery = '';

  // The filter dropdown categories
  final List<String> filterCategories = [
    'Breakfast Wines',
    'Lunch Wines',
    'Dinner Wines',
    'Event Wines',
    'Wine Cases',
    'Gifting Wines',
  ];

  void _showFilterMenu(BuildContext context) async {
    final RenderBox button = context.findRenderObject() as RenderBox;
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final Offset offset = button.localToGlobal(Offset.zero);

    final String? selectedCategory = await showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
        offset.dx,
        offset.dy + button.size.height,
        offset.dx + button.size.width,
        offset.dy + button.size.height * 2,
      ),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: _kAccent.withOpacity(0.2)),
      ),
      color: Colors.grey[900],
      items: filterCategories.map((category) {
        return PopupMenuItem<String>(
          value: category,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              category,
              style: const TextStyle(
                color: _kAccent,
                fontSize: 16,
              ),
            ),
          ),
        );
      }).toList(),
    );

    if (selectedCategory != null) {
      if (selectedCategory.toLowerCase() != widget.categoryName.toLowerCase()) {
        Navigator.pushReplacementNamed(
          context,
          '/category-wines',
          arguments: {'categoryName': selectedCategory},
        );
      } else {
        setState(() {
          _searchQuery = '';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final wines = ref.watch(winesProvider);

    final filtered = wines
        .where((wine) =>
    wine.category.toLowerCase() == widget.categoryName.toLowerCase())
        .where((wine) =>
        wine.name.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();

    // Get total number of items in the cart
    final totalCartItems = ref.watch(cartProvider).fold<int>(
      0,
          (sum, item) => sum + item.quantity,
    );

    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: _kAccent),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.categoryName,
          style: const TextStyle(
            color: _kAccent,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined, color: _kAccent),
                onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
              ),
              if (totalCartItems > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: _kPrimary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      totalCartItems.toString(),
                      style: const TextStyle(
                        color: _kAccent,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.person_outline, color: _kAccent),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: _kPrimary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: _kAccent),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      onChanged: (value) => setState(() => _searchQuery = value),
                      style: const TextStyle(color: _kAccent),
                      decoration: const InputDecoration.collapsed(
                        hintText: 'Search',
                        hintStyle: TextStyle(color: _kAccent),
                      ),
                    ),
                  ),
                  Builder(
                    builder: (context) => IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      icon: const Icon(Icons.filter_list, color: _kAccent),
                      onPressed: () => _showFilterMenu(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.68,
              ),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final wine = filtered[index];
                return Card(
                  color: Colors.grey[900],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/wine-detail',
                        arguments: {'wine': wine},
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                          child: Container(
                            height: 130,
                            color: Colors.grey[800],
                            child: Center(
                              child: Image.asset(
                                wine.imageUrl,
                                fit: BoxFit.contain,
                                width: double.infinity,
                                errorBuilder: (context, error, stackTrace) =>
                                    Icon(Icons.broken_image, color: Colors.grey[700], size: 40),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                wine.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: _kAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                wine.category,
                                style: const TextStyle(color: Colors.white70, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                wine.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(color: Colors.white60, fontSize: 12),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'R${wine.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  color: _kAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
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
          ),
        ],
      ),
    );
  }
}
