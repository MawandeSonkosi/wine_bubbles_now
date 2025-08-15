import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/core/routes.dart';
import 'package:wine_bubbles_now/data/models/add_on.dart';
import 'package:wine_bubbles_now/features/cart/cart_provider.dart';
import 'package:wine_bubbles_now/features/addons/add_on_list_screen.dart'; // make sure this exists

const _kPrimary = Color(0xFF7A0026);
const _kAccent = Color(0xFFE6C79C);
const _kBg = Color(0xFF121212);

class AddOnDetailScreen extends ConsumerStatefulWidget {
  final AddOn addOn;

  const AddOnDetailScreen({super.key, required this.addOn});

  @override
  ConsumerState<AddOnDetailScreen> createState() => _AddOnDetailScreenState();
}

class _AddOnDetailScreenState extends ConsumerState<AddOnDetailScreen> {
  int quantity = 1;

  void _increment() => setState(() => quantity++);
  void _decrement() => setState(() {
    if (quantity > 1) quantity--;
  });

  void _addToCart() {
    // Convert AddOn to Wine and add to cart
    ref.read(cartProvider.notifier).addItemWithQuantity(widget.addOn.toWine(), quantity);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added $quantity x ${widget.addOn.name} to cart'),
        duration: const Duration(seconds: 2),
        backgroundColor: _kPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartCount = ref.watch(cartProvider).fold<int>(0, (sum, item) => sum + item.quantity);

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.addOnList,
                            arguments: {'initialCategory': widget.addOn.category},
                          );
                        },
                        child: const Icon(Icons.arrow_back, color: _kAccent),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'ADD-ON',
                        style: TextStyle(color: _kAccent, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ],
                  ),
                  Stack(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.shopping_cart_outlined),
                        color: _kAccent,
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
                      ),
                      if (cartCount > 0)
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(color: _kPrimary, borderRadius: BorderRadius.circular(10)),
                            constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                            child: Text(cartCount.toString(),
                                style: const TextStyle(color: _kAccent, fontSize: 10),
                                textAlign: TextAlign.center),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),

            // Add-On Detail
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _AddOnDetail(addOn: widget.addOn),
                    const SizedBox(height: 20),
                    _QuantitySelector(quantity: quantity, onIncrement: _increment, onDecrement: _decrement),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
                      child: SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: _kPrimary,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                          onPressed: _addToCart,
                          child: const Text('Add to Cart', style: TextStyle(color: _kAccent, fontSize: 18)),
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

// Widgets
class _QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const _QuantitySelector({required this.quantity, required this.onIncrement, required this.onDecrement});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _QuantityButton(icon: Icons.remove, onTap: onDecrement),
          Container(
            width: 60,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: const Color(0xFF2A2A2A), borderRadius: BorderRadius.circular(8)),
            child: Text(quantity.toString(), style: const TextStyle(color: _kAccent, fontSize: 20)),
          ),
          _QuantityButton(icon: Icons.add, onTap: onIncrement),
        ],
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
        decoration: BoxDecoration(color: const Color(0xFF2A2A2A), borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, color: _kAccent),
      ),
    );
  }
}

class _AddOnDetail extends StatelessWidget {
  final AddOn addOn;

  const _AddOnDetail({required this.addOn});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF2A2A2A), borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Container(
            height: 300,
            child: addOn.imageUrl != null
                ? Image.asset(addOn.imageUrl!, fit: BoxFit.contain)
                : const Icon(Icons.celebration, color: Colors.white, size: 100),
          ),
          const SizedBox(height: 16),
          Text(addOn.name,
              textAlign: TextAlign.center,
              style: const TextStyle(color: _kAccent, fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(addOn.category.toUpperCase(),
              style: const TextStyle(color: _kAccent, fontSize: 14, fontWeight: FontWeight.w300, letterSpacing: 1)),
          const SizedBox(height: 6),
          Text('R${addOn.price.toStringAsFixed(2)}',
              style: const TextStyle(color: _kAccent, fontSize: 18)),
        ],
      ),
    );
  }
}
