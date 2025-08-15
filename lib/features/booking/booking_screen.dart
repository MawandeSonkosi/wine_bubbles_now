import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:wine_bubbles_now/data/models/booking.dart';
import 'package:wine_bubbles_now/data/models/location.dart';
import 'package:wine_bubbles_now/data/models/add_on.dart';
import 'package:wine_bubbles_now/features/addons/add_ons.dart';
import 'package:wine_bubbles_now/features/booking/booking_provider.dart';
import 'package:wine_bubbles_now/features/booking/booking_confirmation_screen.dart';
import '../cart/cart_provider.dart';

const _kPrimary = Color(0xFF7A0026);
const _kAccent = Color(0xFFD8C09D);
const _kBg = Color(0xFF0F0F0F);

class BookingScreen extends ConsumerStatefulWidget {
  final String userId;

  const BookingScreen({super.key, required this.userId});

  @override
  ConsumerState<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends ConsumerState<BookingScreen> {
  int _currentNavIndex = 2;
  late final Location africanWineBarLocation;
  final List<AddOn> _availableAddOns = mockAddOns;

  @override
  void initState() {
    super.initState();
    africanWineBarLocation = const Location(
      id: '1',
      name: 'African Wine Bar',
      address: '123 Main Street, Cape Town',
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(bookingProvider.notifier).loadUserBookings(widget.userId);
    });
  }

  Booking getCurrentBooking() {
    final bookingState = ref.read(bookingProvider);
    return Booking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: widget.userId,
      type: 'African Wine Bar',
      date: bookingState.selectedDate ?? DateTime.now(),
      time: bookingState.selectedTime?.format(context) ?? '18:00',
      numberOfGuests: bookingState.numberOfGuests,
      includesSommelier: bookingState.selectedAddOns.any(
              (a) => a.name.toLowerCase().contains('sommelier')),
      addOns: bookingState.selectedAddOns,
      specialRequest: bookingState.specialRequests ?? '',
      location: africanWineBarLocation,
      totalAmount: bookingState.totalPrice,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bookingState = ref.watch(bookingProvider);
    final bookingNotifier = ref.read(bookingProvider.notifier);

    final sommelierAddOn = _availableAddOns.firstWhere(
          (addOn) => addOn.name.toLowerCase().contains('sommelier'),
      orElse: () =>
          AddOn(id: 999, name: 'Sommelier', price: 250.0, category: 'Sommelier'),
    );

    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kPrimary,
        title: const Text(
          'Book African WineBar',
          style: TextStyle(color: _kAccent, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: _kAccent),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
          IconButton(
            icon: const Icon(Icons.person, color: _kAccent),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date Selection
            Row(
              children: [
                const Text('Date', style: TextStyle(color: _kAccent, fontSize: 16)),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    bookingState.selectedDate != null
                        ? DateFormat('MMM dd, yyyy').format(bookingState.selectedDate!)
                        : 'Not selected',
                    style: const TextStyle(color: _kAccent),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final pickedDate = await showDatePicker(
                      context: context,
                      initialDate: bookingState.selectedDate ?? DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                      builder: (context, child) {
                        return Theme(
                          data: ThemeData.dark().copyWith(
                            colorScheme: const ColorScheme.dark(
                              primary: _kPrimary,
                              surface: _kBg,
                              onSurface: _kAccent,
                            ),
                            dialogBackgroundColor: _kBg,
                          ),
                          child: child!,
                        );
                      },
                    );
                    if (pickedDate != null) {
                      bookingNotifier.setDate(pickedDate);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kPrimary,
                    foregroundColor: _kAccent,
                  ),
                  child: const Text('Pick Date'),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Time Selection
            Row(
              children: [
                const Text('Time', style: TextStyle(color: _kAccent, fontSize: 16)),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    bookingState.selectedTime != null
                        ? bookingState.selectedTime!.format(context)
                        : 'Not selected',
                    style: const TextStyle(color: _kAccent),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final pickedTime = await showTimePicker(
                      context: context,
                      initialTime: bookingState.selectedTime ??
                          const TimeOfDay(hour: 18, minute: 0),
                      builder: (context, child) {
                        return Theme(
                          data: ThemeData.dark().copyWith(
                            colorScheme: const ColorScheme.dark(
                              primary: _kPrimary,
                              surface: _kBg,
                              onSurface: _kAccent,
                            ),
                            dialogBackgroundColor: _kBg,
                          ),
                          child: child!,
                        );
                      },
                    );
                    if (pickedTime != null) {
                      bookingNotifier.setTime(pickedTime);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kPrimary,
                    foregroundColor: _kAccent,
                  ),
                  child: const Text('Pick Time'),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Location
            const Text('Location', style: TextStyle(color: _kAccent, fontSize: 16)),
            const SizedBox(height: 6),
            Text(
              '${africanWineBarLocation.name} - ${africanWineBarLocation.address}',
              style: const TextStyle(color: _kAccent),
            ),

            const SizedBox(height: 16),

            // Number of Guests
            Row(
              children: [
                const Text('Number of Guests', style: TextStyle(color: _kAccent, fontSize: 16)),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(Icons.remove, color: _kAccent),
                  onPressed: () {
                    if (bookingState.numberOfGuests > 1) {
                      bookingNotifier.setNumberOfGuests(bookingState.numberOfGuests - 1);
                    }
                  },
                ),
                Text(
                  bookingState.numberOfGuests.toString(),
                  style: const TextStyle(color: _kAccent, fontSize: 18),
                ),
                IconButton(
                  icon: const Icon(Icons.add, color: _kAccent),
                  onPressed: () {
                    bookingNotifier.setNumberOfGuests(bookingState.numberOfGuests + 1);
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Sommelier Add-on
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Book Sommelier', style: TextStyle(color: _kAccent, fontSize: 16)),
                const SizedBox(width: 6),
                Transform.scale(
                  scale: 1.0,
                  child: Checkbox(
                    value: bookingState.selectedAddOns.any((a) => a.id == sommelierAddOn.id),
                    onChanged: (_) => bookingNotifier.toggleAddOn(sommelierAddOn),
                    activeColor: _kPrimary,
                    checkColor: _kAccent,
                    side: const BorderSide(color: _kAccent),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Other Add-ons
            const Text('Add-ons', style: TextStyle(color: _kAccent)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: _availableAddOns.map((addOn) {
                if (addOn.id == sommelierAddOn.id) return const SizedBox.shrink();
                final selected = bookingState.selectedAddOns.any((a) => a.id == addOn.id);
                return FilterChip(
                  label: Text('${addOn.name} (R${addOn.price.toStringAsFixed(2)})',
                      style: const TextStyle(color: _kAccent)),
                  selected: selected,
                  selectedColor: _kPrimary,
                  checkmarkColor: _kAccent,
                  onSelected: (_) => bookingNotifier.toggleAddOn(addOn),
                  backgroundColor: Colors.grey[800],
                );
              }).toList(),
            ),

            const SizedBox(height: 16),

            // Special Requests
            const Text('Special Requests (Optional)', style: TextStyle(color: _kAccent)),
            const SizedBox(height: 8),
            TextField(
              onChanged: bookingNotifier.setSpecialRequests,
              maxLines: 3,
              style: const TextStyle(color: _kAccent),
              decoration: InputDecoration(
                hintText: 'Any special requirements...',
                hintStyle: const TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: _kAccent.withOpacity(0.5)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: _kAccent.withOpacity(0.5)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: _kAccent),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Confirm Booking and Add to Cart
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: bookingState.isSubmitting
                      ? null
                      : () {
                    final booking = getCurrentBooking();
                    ref.read(cartProvider.notifier).addBooking(booking);

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookingConfirmationScreen(booking: booking),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kPrimary,
                    minimumSize: const Size(180, 45),
                  ),
                  child: const Text(
                    'Confirm Booking',
                    style: TextStyle(color: _kAccent),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/booking-history'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kPrimary,
                    minimumSize: const Size(150, 45),
                  ),
                  child: const Text('Booking History', style: TextStyle(color: _kAccent)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}