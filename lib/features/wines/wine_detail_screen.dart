import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/core/routes.dart';
import 'package:wine_bubbles_now/data/models/wine.dart';
import 'package:wine_bubbles_now/features/cart/cart_provider.dart';
import 'package:wine_bubbles_now/features/wines/wines.dart'; // for mockWines

const _kPrimary = Color(0xFF7A0026);
const _kAccent = Color(0xFFE6C79C);
const _kBg = Color(0xFF121212);
const _kCardBg = Color(0xFF2A2A2A);

class WineDetailScreen extends ConsumerStatefulWidget {
  final Wine wine;

  const WineDetailScreen({super.key, required this.wine});

  @override
  ConsumerState<WineDetailScreen> createState() => _WineDetailScreenState();
}

class _WineDetailScreenState extends ConsumerState<WineDetailScreen> {
  int quantity = 1;
  String searchQuery = '';
  List<Wine> filteredWines = mockWines;
  final List<String> wineTypes = ['White Wine', 'Red Wine', 'Champagne'];

  void _increment() => setState(() => quantity++);
  void _decrement() => setState(() {
    if (quantity > 1) quantity--;
  });

  void _search(String query) {
    setState(() {
      searchQuery = query;
      filteredWines = mockWines
          .where((wine) =>
      wine.name.toLowerCase().contains(query.toLowerCase()) ||
          wine.type.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void _showFilterMenu(BuildContext context) async {
    final RenderBox button = context.findRenderObject() as RenderBox;
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final Offset offset = button.localToGlobal(Offset.zero);

    final String? selectedType = await showMenu<String>(
      context: context,
      position: RelativeRect.fromSize(
        Rect.fromPoints(
          offset + Offset(0, button.size.height),
          offset + Offset(button.size.width, button.size.height * 2),
        ),
        overlay.size,
      ),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: _kAccent.withOpacity(0.2)),
      ),
      color: _kCardBg,
      items: wineTypes.map((type) {
        return PopupMenuItem<String>(
          value: type,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              type,
              style: const TextStyle(
                color: _kAccent,
                fontSize: 16,
              ),
            ),
          ),
        );
      }).toList(),
    );

    if (selectedType != null) {
      _search(selectedType);
    }
  }

  void _addToCart() {
    // Add the wine to cart with the selected quantity
    ref.read(cartProvider.notifier).addItemWithQuantity(widget.wine, quantity);

    // Show confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added $quantity ${widget.wine.name} to cart'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        backgroundColor: _kPrimary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Column(
          children: [
            // TOP BAR with Back and Wine Type
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back, color: _kAccent),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        widget.wine.type,
                        style: const TextStyle(
                          color: _kAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Stack(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.shopping_cart_outlined),
                            color: _kAccent,
                            onPressed: () {
                              Navigator.pushNamed(context, AppRoutes.cart);
                            },
                          ),
                          // Cart item count badge
                          ref.watch(cartProvider).isNotEmpty
                              ? Positioned(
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
                                ref.watch(cartProvider)
                                    .fold<int>(0, (sum, item) => sum + item.quantity)
                                    .toString(),
                                style: const TextStyle(
                                  color: _kAccent,
                                  fontSize: 10,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          )
                              : const SizedBox(),
                        ],
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.person_outline, color: _kAccent),
                    ],
                  ),
                ],
              ),
            ),

            // Rest of your existing code remains the same...
            // Search and Filter Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
                        onChanged: _search,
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

            const SizedBox(height: 16),

            // SEARCH RESULTS or MAIN DETAIL
            if (searchQuery.isNotEmpty)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: GridView.builder(
                    itemCount: filteredWines.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.7,
                    ),
                    itemBuilder: (context, index) {
                      final wine = filteredWines[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => WineDetailScreen(wine: wine),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: _kCardBg,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(12)),
                                  child: Image.asset(
                                    wine.imageUrl,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) =>
                                        Container(
                                          color: Colors.grey[800],
                                          child: Icon(Icons.wine_bar,
                                              color: Colors.white, size: 40),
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
                                      style: const TextStyle(color: _kAccent),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'R${wine.price.toStringAsFixed(2)}',
                                      style: const TextStyle(color: _kAccent),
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
              )
            else
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.symmetric(horizontal: 24),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: _kCardBg,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Container(
                              height: 300,
                              child: Image.asset(
                                widget.wine.imageUrl,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) =>
                                    Center(
                                      child: Icon(Icons.wine_bar,
                                          color: Colors.white, size: 100),
                                    ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              widget.wine.name,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: _kAccent,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              widget.wine.type.toUpperCase(),
                              style: const TextStyle(
                                color: _kAccent,
                                fontSize: 14,
                                fontWeight: FontWeight.w300,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'R${widget.wine.price.toStringAsFixed(2)}',
                              style: const TextStyle(
                                color: _kAccent,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _QuantityButton(icon: Icons.remove, onTap: _decrement),
                            Container(
                              width: 60,
                              height: 48,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: _kCardBg,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                quantity.toString(),
                                style: const TextStyle(
                                  color: _kAccent,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                            _QuantityButton(icon: Icons.add, onTap: _increment),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 16),
                        child: SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _kPrimary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: _addToCart,
                            child: const Text(
                              'Add to Cart',
                              style: TextStyle(
                                color: _kAccent,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QuantityButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: _kCardBg,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: _kAccent),
      ),
    );
  }
}