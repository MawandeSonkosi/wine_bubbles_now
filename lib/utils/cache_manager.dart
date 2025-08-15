// lib/utils/cache_manager.dart
import 'package:wine_bubbles_now/data/models/pagination.dart';
import 'package:wine_bubbles_now/data/models/user.dart';
import 'package:wine_bubbles_now/data/models/booking.dart';
import 'package:wine_bubbles_now/data/models/ad_banner.dart';

class CacheManager {
  final Map<String, dynamic> _cache = {};

  // User caching methods
  PaginatedResult<User>? getUsers({
    required int page, 
    required int pageSize,
    String? searchQuery,
  }) {
    final key = _buildUserCacheKey(page, pageSize, searchQuery);
    return _cache[key] as PaginatedResult<User>?;
  }

  void cacheUsers(
    PaginatedResult<User> result, {
    required int page,
    required int pageSize,
    String? searchQuery,
  }) {
    final key = _buildUserCacheKey(page, pageSize, searchQuery);
    _cache[key] = result;
  }

  // Booking caching methods
  PaginatedResult<Booking>? getBookings({
    required int page,
    required int pageSize,
    BookingFilter? filter,
  }) {
    final key = _buildBookingCacheKey(page, pageSize, filter);
    return _cache[key] as PaginatedResult<Booking>?;
  }

  void cacheBookings(
    PaginatedResult<Booking> result, {
    required int page,
    required int pageSize,
    BookingFilter? filter,
  }) {
    final key = _buildBookingCacheKey(page, pageSize, filter);
    _cache[key] = result;
  }

  // Banner caching methods
  PaginatedResult<AdBanner>? getBanners({
    required int page,
    required int pageSize,
  }) {
    final key = _buildBannerCacheKey(page, pageSize);
    return _cache[key] as PaginatedResult<AdBanner>?;
  }

  void cacheBanners(
    PaginatedResult<AdBanner> result, {
    required int page,
    required int pageSize,
  }) {
    final key = _buildBannerCacheKey(page, pageSize);
    _cache[key] = result;
  }

  // Cache invalidation methods
  void invalidateUsersCache() {
    _cache.removeWhere((key, _) => key.startsWith('users-'));
  }

  void invalidateBookingsCache() {
    _cache.removeWhere((key, _) => key.startsWith('bookings-'));
  }

  void invalidateBannersCache() {
    _cache.removeWhere((key, _) => key.startsWith('banners-'));
  }

  // Helper methods for building cache keys
  String _buildUserCacheKey(int page, int pageSize, String? searchQuery) {
    return 'users-$page-$pageSize-${searchQuery ?? ''}';
  }

  String _buildBookingCacheKey(int page, int pageSize, BookingFilter? filter) {
    return 'bookings-$page-$pageSize-${filter?.name ?? 'all'}';
  }

  String _buildBannerCacheKey(int page, int pageSize) {
    return 'banners-$page-$pageSize';
  }
}