import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/wine.dart';
import '../../data/models/booking.dart';

class CartItem {
  final Wine? wine;
  final Booking? booking;
  int quantity;

  CartItem.wine({required this.wine, this.quantity = 1}) : booking = null;
  CartItem.booking({required this.booking, this.quantity = 1}) : wine = null;

  double get subtotal {
    if (wine != null) return wine!.price * quantity;
    if (booking != null) return booking!.totalAmount * quantity;
    return 0;
  }

  String get name {
    if (wine != null) return wine!.name;
    if (booking != null) return 'Booking - ${booking!.type}';
    return '';
  }

  String get id {
    if (wine != null) return wine!.id.toString();
    if (booking != null) return booking!.id.toString();
    return '';
  }
}

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  // ----- Delivery fields -----
  String? _deliveryAddress;
  String? get deliveryAddress => _deliveryAddress;

  /// Call this from your delivery page, e.g.
  /// ref.read(cartProvider.notifier).setDeliveryAddress(addressText)
  void setDeliveryAddress(String address) {
    _deliveryAddress = address.trim().isEmpty ? null : address.trim();
    // trigger rebuilds for widgets watching cartProvider
    state = List<CartItem>.from(state);
  }

  void clearDeliveryAddress() {
    _deliveryAddress = null;
    state = List<CartItem>.from(state);
  }

  bool get needsDelivery => hasWineOrAddOns; // wines/add-ons require address

  // ----- Totals -----
  double get totalAmount =>
      state.fold(0, (total, item) => total + item.subtotal);

  int get totalItems =>
      state.fold(0, (total, item) => total + item.quantity);

  bool get hasWineOrAddOns =>
      state.any((item) => item.wine != null);

  bool get hasOnlyBookings =>
      state.isNotEmpty && state.every((item) => item.booking != null);

  // ----- Wine Logic -----
  void addItem(Wine wine) => addItemWithQuantity(wine, 1);

  void addItemWithQuantity(Wine wine, int quantity) {
    assert(quantity > 0, 'Quantity must be positive');

    final existingIndex = state.indexWhere((item) => item.wine?.id == wine.id);
    if (existingIndex >= 0) {
      state = [
        ...state.sublist(0, existingIndex),
        CartItem.wine(
          wine: wine,
          quantity: state[existingIndex].quantity + quantity,
        ),
        ...state.sublist(existingIndex + 1)
      ];
    } else {
      state = [...state, CartItem.wine(wine: wine, quantity: quantity)];
    }
  }

  void updateQuantity(Wine wine, int newQuantity) {
    assert(newQuantity >= 0, 'Quantity cannot be negative');

    final existingIndex = state.indexWhere((item) => item.wine?.id == wine.id);
    if (existingIndex >= 0) {
      if (newQuantity == 0) {
        removeItem(wine);
      } else {
        state = [
          ...state.sublist(0, existingIndex),
          CartItem.wine(wine: wine, quantity: newQuantity),
          ...state.sublist(existingIndex + 1)
        ];
      }
    }
  }

  void removeItem(Wine wine) {
    state = state.where((item) => item.wine?.id != wine.id).toList();
  }

  bool contains(Wine wine) =>
      state.any((item) => item.wine?.id == wine.id);

  int getQuantity(Wine wine) {
    final item = state.firstWhere(
          (item) => item.wine?.id == wine.id,
      orElse: () => CartItem.wine(wine: wine, quantity: 0),
    );
    return item.quantity;
  }

  // ----- Booking Logic -----
  void addBooking(Booking booking, {int quantity = 1}) {
    final existingIndex =
    state.indexWhere((item) => item.booking?.id == booking.id);

    if (existingIndex >= 0) {
      state = [
        ...state.sublist(0, existingIndex),
        CartItem.booking(
          booking: booking,
          quantity: state[existingIndex].quantity + quantity,
        ),
        ...state.sublist(existingIndex + 1),
      ];
    } else {
      state = [...state, CartItem.booking(booking: booking, quantity: quantity)];
    }
  }

  void updateBookingQuantity(Booking booking, int newQuantity) {
    final existingIndex =
    state.indexWhere((item) => item.booking?.id == booking.id);

    if (existingIndex >= 0) {
      if (newQuantity == 0) {
        removeBooking(booking);
      } else {
        state = [
          ...state.sublist(0, existingIndex),
          CartItem.booking(booking: booking, quantity: newQuantity),
          ...state.sublist(existingIndex + 1),
        ];
      }
    }
  }

  void removeBooking(Booking booking) {
    state = state.where((item) => item.booking?.id != booking.id).toList();
  }

  bool containsBooking(Booking booking) =>
      state.any((item) => item.booking?.id == booking.id);

  // Optional: clear everything after successful checkout
  void clearCart() {
    state = [];
    _deliveryAddress = null;
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier();
});
