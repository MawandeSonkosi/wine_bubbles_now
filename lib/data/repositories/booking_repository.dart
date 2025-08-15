import 'package:wine_bubbles_now/data/models/booking.dart';
import 'package:wine_bubbles_now/data/repositories/base_repository.dart';

class BookingRepository extends BaseRepository {
  BookingRepository(super.apiService);

  Future<List<Booking>> getUserBookings(String userId) async {
    final response = await apiService.get('bookings?userId=$userId');
    return (response['data'] as List)
        .map((json) => Booking.fromJson(json))
        .toList();
  }

  Future<Booking> getBooking(String bookingId) async {
    final response = await apiService.get('bookings/$bookingId');
    return Booking.fromJson(response['data']);
  }

  Future<Booking> createBooking(Booking booking) async {
    final response = await apiService.post(
      'bookings',
      booking.toJson(),
    );
    return Booking.fromJson(response['data']);
  }

  Future<Booking> updateBooking(Booking booking) async {
    final response = await apiService.put(
      'bookings/${booking.id}',
      booking.toJson(),
    );
    return Booking.fromJson(response['data']);
  }

  Future<void> cancelBooking(String bookingId) async {
    await apiService.delete('bookings/$bookingId');
  }
}
