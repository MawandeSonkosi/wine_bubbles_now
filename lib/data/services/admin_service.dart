import 'package:wine_bubbles_now/data/models/pagination.dart';
import 'package:wine_bubbles_now/data/models/user.dart';
import 'package:wine_bubbles_now/data/models/booking.dart';
import 'package:wine_bubbles_now/data/models/ad_banner.dart';
import 'package:wine_bubbles_now/data/repositories/admin_repository.dart';

class AdminService {
  final AdminRepository _adminRepository;

  AdminService(this._adminRepository);

  // User Management
  Future<PaginatedResult<User>> getUsers({
    int page = 1,
    int pageSize = 20,
    String? searchQuery,
  }) async {
    try {
      return await _adminRepository.getUsers(
        page: page,
        pageSize: pageSize,
        searchQuery: searchQuery,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateUserStatus(User user) async {
    try {
      await _adminRepository.updateUser(user.toJson());
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteUser(int userId) async {
    try {
      await _adminRepository.deleteUser(userId);
    } catch (e) {
      rethrow;
    }
  }

  // Booking Management
  Future<PaginatedResult<Booking>> getBookings({
    int page = 1,
    int pageSize = 20,
    BookingFilter? filter,
  }) async {
    try {
      return await _adminRepository.getBookings(
        page: page,
        pageSize: pageSize,
        filter: filter,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateBookingStatus(Booking booking) async {
    try {
      await _adminRepository.updateBooking(booking.toJson());
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteBooking(int bookingId) async {
    try {
      await _adminRepository.deleteBooking(bookingId);
    } catch (e) {
      rethrow;
    }
  }

  // Banner Management
  Future<PaginatedResult<AdBanner>> getBanners({
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      return await _adminRepository.getBanners(
        page: page,
        pageSize: pageSize,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateBannerStatus(AdBanner banner) async {
    try {
      await _adminRepository.updateBanner(banner.toJson());
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteBanner(int bannerId) async {
    try {
      await _adminRepository.deleteBanner(bannerId);
    } catch (e) {
      rethrow;
    }
  }

  // Helper method to get all items without pagination
  Future<List<User>> getAllUsers() async {
    try {
      final result = await getUsers(page: 1, pageSize: 1000);
      return result.items;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Booking>> getAllBookings() async {
    try {
      final result = await getBookings(page: 1, pageSize: 1000);
      return result.items;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<AdBanner>> getAllBanners() async {
    try {
      final result = await getBanners(page: 1, pageSize: 1000);
      return result.items;
    } catch (e) {
      rethrow;
    }
  }
}