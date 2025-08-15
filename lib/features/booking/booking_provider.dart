import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/data/models/add_on.dart';
import 'package:wine_bubbles_now/data/models/booking.dart';
import 'package:wine_bubbles_now/data/models/location.dart';

final bookingProvider = ChangeNotifierProvider<BookingNotifier>((ref) {
  return BookingNotifier();
});

class BookingNotifier extends ChangeNotifier {
  Booking? _currentBooking;
  String? _errorMessage;
  List<Booking> _userBookings = [];
  bool _isLoadingBookings = false;

  // Booking form state
  String _bookingType = 'wineBar'; // matches Booking.type string
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  final List<AddOn> _selectedAddOns = [];
  int _numberOfGuests = 1;
  String _specialRequests = '';
  bool _isSubmitting = false;

  // Fixed African Wine Bar location (const constructor, string id)
  final Location africanWineBarLocation = const Location(
    id: '1',
    name: 'African Wine Bar',
    address: '123 Main Street, Cape Town',
  );

  // Getters
  String get bookingType => _bookingType;
  DateTime? get selectedDate => _selectedDate;
  TimeOfDay? get selectedTime => _selectedTime;
  Location get location => africanWineBarLocation; // fixed location
  List<AddOn> get selectedAddOns => _selectedAddOns;
  int get numberOfGuests => _numberOfGuests;
  String get specialRequests => _specialRequests;
  bool get isSubmitting => _isSubmitting;
  bool get isLoadingBookings => _isLoadingBookings;
  Booking? get currentBooking => _currentBooking;
  List<Booking> get userBookings => _userBookings;
  String? get errorMessage => _errorMessage;

  // Calculate total price (example base prices)
  double get totalPrice {
    double basePrice = _bookingType == 'wineBar'
        ? 50.0
        : _bookingType == 'sommelier'
        ? 100.0
        : 75.0; // tastingEvent price
    double addOnsTotal =
    _selectedAddOns.fold(0.0, (sum, addOn) => sum + addOn.price);
    return basePrice + addOnsTotal;
  }

  // Setters
  void setBookingType(String type) {
    _bookingType = type;
    _errorMessage = null;
    notifyListeners();
  }

  void setDate(DateTime date) {
    _selectedDate = date;
    _errorMessage = null;
    notifyListeners();
  }

  void setTime(TimeOfDay time) {
    _selectedTime = time;
    _errorMessage = null;
    notifyListeners();
  }

  void setNumberOfGuests(int count) {
    _numberOfGuests = count;
    _errorMessage = null;
    notifyListeners();
  }

  void setSpecialRequests(String requests) {
    _specialRequests = requests;
    _errorMessage = null;
    notifyListeners();
  }

  void toggleAddOn(AddOn addOn) {
    if (_selectedAddOns.any((a) => a.id == addOn.id)) {
      _selectedAddOns.removeWhere((a) => a.id == addOn.id);
    } else {
      _selectedAddOns.add(addOn);
    }
    _errorMessage = null;
    notifyListeners();
  }

  // Validation
  bool validateForm() {
    if (_selectedDate == null) {
      _errorMessage = 'Please select a date';
      notifyListeners();
      return false;
    }
    if (_selectedTime == null) {
      _errorMessage = 'Please select a time';
      notifyListeners();
      return false;
    }
    _errorMessage = null;
    return true;
  }

  // Submit booking (mocked, no network call)
  Future<bool> submitBooking(String userId) async {
    if (!validateForm()) return false;

    _isSubmitting = true;
    notifyListeners();

    try {
      // Simulate delay instead of real API call
      await Future.delayed(const Duration(seconds: 1));

      final bookingDateTime = DateTime(
        _selectedDate!.year,
        _selectedDate!.month,
        _selectedDate!.day,
        _selectedTime!.hour,
        _selectedTime!.minute,
      );

      final booking = Booking(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: userId,
        type: _bookingType,
        date: _selectedDate!,
        time:
        "${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}",
        numberOfGuests: _numberOfGuests,
        includesSommelier: _bookingType == 'sommelier',
        addOns: List.from(_selectedAddOns),
        specialRequest: _specialRequests,
        location: africanWineBarLocation,
        totalAmount: totalPrice,
      );

      _currentBooking = booking;
      _userBookings.insert(0, booking);

      _resetForm();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to create booking: ${e.toString()}';
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  // Load user bookings (mocked, no network call)
  Future<void> loadUserBookings(String userId) async {
    _isLoadingBookings = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 1));

      // Mock data example - empty or some dummy booking list
      _userBookings = [
        Booking(
          id: '123',
          userId: userId,
          type: 'wineBar',
          date: DateTime.now().subtract(const Duration(days: 1)),
          time: '18:00',
          numberOfGuests: 2,
          includesSommelier: false,
          addOns: [],
          specialRequest: '',
          location: africanWineBarLocation,
          totalAmount: 50.0,
        )
      ];
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to load bookings';
    } finally {
      _isLoadingBookings = false;
      notifyListeners();
    }
  }

  void _resetForm() {
    _bookingType = 'wineBar';
    _selectedDate = null;
    _selectedTime = null;
    _selectedAddOns.clear();
    _numberOfGuests = 1;
    _specialRequests = '';
    _errorMessage = null;
  }

  void clearCurrentBooking() {
    _currentBooking = null;
    notifyListeners();
  }
}
