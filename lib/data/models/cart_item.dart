// lib/data/models/cart_item.dart
import 'wine.dart';
import 'booking.dart';

enum CartItemType { wine, booking }

class CartItem {
  final CartItemType type;
  final dynamic item; // Either Wine or Booking
  int quantity;

  CartItem({
    required this.type,
    required this.item,
    this.quantity = 1,
  });

  double get totalPrice {
    switch (type) {
      case CartItemType.wine:
        final wine = item as Wine;
        return wine.price * quantity;
      case CartItemType.booking:
        final booking = item as Booking;
        return booking.totalPrice * quantity;
    }
  }
}
