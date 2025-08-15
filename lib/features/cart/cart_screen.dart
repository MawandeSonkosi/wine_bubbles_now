import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/features/cart/checkout.dart';
import 'package:wine_bubbles_now/features/delivery/delivery.dart';
import '../../data/models/wine.dart';
import '../../data/models/booking.dart';

import 'cart_provider.dart';

const _kPrimary = Color(0xFF7A0026);
const _kAccent = Color(0xFFE6C79C);
const _kBg = Color(0xFF121212);
const _kCardBg = Color(0xFF2A2A2A);

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);
    final total = ref.read(cartProvider.notifier).totalAmount;

    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg,
        title: const Text(
          'Your Cart',
          style: TextStyle(
            color: _kAccent,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: _kAccent),
        actions: [
          if (cartItems.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Text(
                  '${cartItems.length} ${cartItems.length == 1 ? 'item' : 'items'}',
                  style: const TextStyle(
                    color: _kAccent,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: cartItems.isEmpty
          ? _buildEmptyCart(context)
          : Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: cartItems.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final item = cartItems[index];

                if (item.wine != null) {
                  return _buildWineItem(context, ref, item);
                } else if (item.booking != null) {
                  return _buildBookingItem(context, ref, item);
                }

                return const SizedBox.shrink();
              },
            ),
          ),
          _buildSummarySection(context, ref, total, cartItems),
        ],
      ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 64,
            color: _kAccent.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'Your cart is empty',
            style: TextStyle(
              color: _kAccent,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Browse our wines and add some to your cart',
            style: TextStyle(
              color: _kAccent.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _kPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            ),
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              'Explore Wines',
              style: TextStyle(
                color: _kAccent,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWineItem(BuildContext context, WidgetRef ref, cartItem) {
    final wine = cartItem.wine!;
    final subtotal = wine.price * cartItem.quantity;

    return Container(
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                wine.imageUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 60,
                  height: 60,
                  color: Colors.grey[800],
                  child: const Icon(Icons.wine_bar, color: Colors.white, size: 30),
                ),
              ),
            ),
            title: Text(
              wine.name,
              style: const TextStyle(color: _kAccent, fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('R${wine.price.toStringAsFixed(2)} each',
                    style: const TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 4),
                Text('R${subtotal.toStringAsFixed(2)} total',
                    style: const TextStyle(color: _kAccent, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove, size: 20),
                      color: _kAccent,
                      onPressed: () {
                        ref.read(cartProvider.notifier).updateQuantity(wine, cartItem.quantity - 1);
                      },
                    ),
                    Container(
                      width: 30,
                      alignment: Alignment.center,
                      child: Text('${cartItem.quantity}',
                          style: const TextStyle(color: _kAccent, fontSize: 16)),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add, size: 20),
                      color: _kAccent,
                      onPressed: () {
                        ref.read(cartProvider.notifier).updateQuantity(wine, cartItem.quantity + 1);
                      },
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  color: Colors.red[300],
                  onPressed: () {
                    ref.read(cartProvider.notifier).removeItem(wine);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingItem(BuildContext context, WidgetRef ref, cartItem) {
    final booking = cartItem.booking!;

    return Container(
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Booking: ${booking.type}',
            style: const TextStyle(color: _kAccent, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'Date: ${booking.date.toLocal().toString().split(' ')[0]}',
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            'Time: ${booking.time}',
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            'Guests: ${booking.numberOfGuests}',
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 4),
          Text(
            'Total: R${booking.totalAmount.toStringAsFixed(2)}',
            style: const TextStyle(color: _kAccent, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              icon: const Icon(Icons.delete_outline),
              color: Colors.red[300],
              onPressed: () {
                ref.read(cartProvider.notifier).removeBooking(booking);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummarySection(
      BuildContext context, WidgetRef ref, double total, List cartItems) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Subtotal',
                style: TextStyle(color: _kAccent.withOpacity(0.8), fontSize: 16),
              ),
              Text(
                'R${total.toStringAsFixed(2)}',
                style: const TextStyle(color: _kAccent, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Delivery',
                style: TextStyle(color: _kAccent.withOpacity(0.8), fontSize: 16),
              ),
              const Text(
                'Free',
                style: TextStyle(color: Colors.green, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const Divider(color: Colors.white24, height: 32, thickness: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: TextStyle(color: _kAccent, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'R${total.toStringAsFixed(2)}',
                style: const TextStyle(color: _kAccent, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _kPrimary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              final hasBooking = cartItems.any((item) => item.booking != null);
              if (hasBooking) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CheckoutScreen()),
                );
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DeliveryPage()),
                );
              }
            },
            child: const Text(
              'Proceed to Checkout',
              style: TextStyle(color: _kAccent, fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
