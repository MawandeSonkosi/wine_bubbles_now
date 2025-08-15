import 'package:wine_bubbles_now/core/app_logger.dart';
import 'package:wine_bubbles_now/data/models/booking.dart';
import 'package:wine_bubbles_now/data/repositories/booking_repository.dart';

class BookingService {
  final BookingRepository _bookingRepository;

  BookingService(this._bookingRepository);

  Future<List<Booking>> getUserBookings(String userId) async {
    try {
      final bookings = await _bookingRepository.getUserBookings(userId);
      AppLogger.debug('Fetched ${bookings.length} bookings for user $userId');
      return bookings
        ..sort((a, b) => b.date.compareTo(a.date)); // Newest first
    } catch (e, stack) {
      AppLogger.error('Failed to fetch user bookings: $e', stack);
      rethrow;
    }
  }

  Future<Booking> getBooking(String bookingId) async {
    try {
      final booking = await _bookingRepository.getBooking(bookingId);
      AppLogger.debug('Fetched booking ${booking.id}');
      return booking;
    } catch (e, stack) {
      AppLogger.error('Failed to fetch booking: $e', stack);
      rethrow;
    }
  }

  Future<Booking> createBooking(Booking booking) async {
    try {
      if (booking.userId.isEmpty) {
        throw ArgumentError('User ID is required');
      }

      // Location validation removed as it's fixed

      final newBooking = await _bookingRepository.createBooking(booking);
      AppLogger.debug('Created booking ${newBooking.id}');
      return newBooking;
    } catch (e, stack) {
      AppLogger.error('Failed to create booking: $e', stack);
      rethrow;
    }
  }

  Future<Booking> updateBooking(Booking booking) async {
    try {
      if (booking.id.isEmpty) {
        throw ArgumentError('Booking ID is required for update');
      }

      final updatedBooking = await _bookingRepository.updateBooking(booking);
      AppLogger.debug('Updated booking ${updatedBooking.id}');
      return updatedBooking;
    } catch (e, stack) {
      AppLogger.error('Failed to update booking: $e', stack);
      rethrow;
    }
  }

  Future<void> cancelBooking(String bookingId) async {
    try {
      if (bookingId.isEmpty) {
        throw ArgumentError('Booking ID is required for cancellation');
      }

      await _bookingRepository.cancelBooking(bookingId);
      AppLogger.debug('Cancelled booking $bookingId');
    } catch (e, stack) {
      AppLogger.error('Failed to cancel booking: $e', stack);
      rethrow;
    }
  }
}
