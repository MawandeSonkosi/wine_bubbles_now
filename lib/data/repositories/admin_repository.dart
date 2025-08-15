import 'package:wine_bubbles_now/data/models/pagination.dart';
import 'package:wine_bubbles_now/data/models/ad_banner.dart';
import 'package:wine_bubbles_now/data/models/booking.dart';
import 'package:wine_bubbles_now/data/models/user.dart';
import 'package:wine_bubbles_now/data/repositories/base_repository.dart';

class AdminRepository extends BaseRepository {
  AdminRepository(super.apiService);

  // User Management
  Future<PaginatedResult<User>> getUsers({
    required int page,
    required int pageSize,
    String? searchQuery,
  }) async {
    final response = await apiService.get(
      'admin/users',
      queryParams: {
        'page': page,
        'pageSize': pageSize,
        if (searchQuery != null) 'search': searchQuery,
      },
    );

    return PaginatedResult<User>(
      items: (response['data']['items'] as List)
          .map((json) => User.fromJson(json))
          .toList(),
      totalCount: response['data']['totalCount'],
      page: page,
      pageSize: pageSize,
    );
  }

  Future<void> updateUser(Map<String, dynamic> userData) async {
    await apiService.put(
      'admin/users/${userData['id']}',
      userData,
    );
  }

  Future<void> deleteUser(int userId) async {
    await apiService.delete('admin/users/$userId');
  }

  // Booking Management
  Future<PaginatedResult<Booking>> getBookings({
    required int page,
    required int pageSize,
    BookingFilter? filter,
  }) async {
    final response = await apiService.get(
      'admin/bookings',
      queryParams: {
        'page': page,
        'pageSize': pageSize,
        if (filter != null) 'filter': filter.name,
      },
    );

    return PaginatedResult<Booking>(
      items: (response['data']['items'] as List)
          .map((json) => Booking.fromJson(json))
          .toList(),
      totalCount: response['data']['totalCount'],
      page: page,
      pageSize: pageSize,
    );
  }

  Future<void> updateBooking(Map<String, dynamic> bookingData) async {
    await apiService.put(
      'admin/bookings/${bookingData['id']}',
      bookingData,
    );
  }

  Future<void> deleteBooking(int bookingId) async {
    await apiService.delete('admin/bookings/$bookingId');
  }

  // Banner Management
  Future<PaginatedResult<AdBanner>> getBanners({
    required int page,
    required int pageSize,
  }) async {
    final response = await apiService.get(
      'admin/banners',
      queryParams: {
        'page': page,
        'pageSize': pageSize,
      },
    );

    return PaginatedResult<AdBanner>(
      items: (response['data']['items'] as List)
          .map((json) => AdBanner.fromJson(json))
          .toList(),
      totalCount: response['data']['totalCount'],
      page: page,
      pageSize: pageSize,
    );
  }

  Future<void> updateBanner(Map<String, dynamic> bannerData) async {
    await apiService.put(
      'admin/banners/${bannerData['id']}',
      bannerData,
    );
  }

  Future<void> deleteBanner(int bannerId) async {
    await apiService.delete('admin/banners/$bannerId');
  }
}