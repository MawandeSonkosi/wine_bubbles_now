import 'package:flutter/foundation.dart';

// ====================== MODELS & ENUMS ======================
class PaginatedResult<T> {
  final List<T> items;
  final int totalCount;
  final int page;
  final int pageSize;

  PaginatedResult({
    required this.items,
    required this.totalCount,
    required this.page,
    required this.pageSize,
  });

  bool get hasMore => (page * pageSize) < totalCount;

  PaginatedResult<T> copyWith({
    List<T>? items,
    int? totalCount,
    int? page,
    int? pageSize,
  }) {
    return PaginatedResult<T>(
      items: items ?? this.items,
      totalCount: totalCount ?? this.totalCount,
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
    );
  }
}

enum BookingFilter {
  upcoming,
  past,
  cancelled,
  all,
}

class AdminServiceException implements Exception {
  final String message;
  final dynamic error;
  final StackTrace stackTrace;

  AdminServiceException({
    required this.message,
    required this.error,
    required this.stackTrace,
  });

  @override
  String toString() => 'AdminServiceException: $message\n$error';
}

// ====================== DATA MODELS ======================
class User {
  final String id;
  final String name;
  final bool isActive;

  User({required this.id, required this.name, this.isActive = true});
}

class Booking {
  final String id;
  final DateTime date;
  final String status;

  Booking({
    required this.id,
    required this.date,
    this.status = 'confirmed',
  });
}

class AdBanner {
  final String id;
  final String imageUrl;
  final bool isActive;

  AdBanner({
    required this.id,
    required this.imageUrl,
    this.isActive = true,
  });
}

// ====================== SERVICE ======================
class AdminService {
  Future<PaginatedResult<User>> getUsers({int page = 1}) async {
    await Future.delayed(const Duration(seconds: 1));
    return PaginatedResult<User>(
      items: List.generate(10, (i) => User(
        id: 'user_${page}_$i', 
        name: 'User ${(page-1)*10 + i}'
      )),
      totalCount: 100,
      page: page,
      pageSize: 10,
    );
  }

  Future<PaginatedResult<Booking>> getBookings({
    int page = 1, 
    BookingFilter filter = BookingFilter.all
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    
    final now = DateTime.now();
    final bookings = List.generate(10, (i) {
      final daysOffset = (page-1)*10 + i;
      return Booking(
        id: 'booking_${page}_$i',
        date: now.add(Duration(days: daysOffset)),
        status: filter == BookingFilter.cancelled 
          ? 'cancelled'
          : filter == BookingFilter.past
            ? 'completed'
            : 'confirmed',
      );
    });

    return PaginatedResult<Booking>(
      items: bookings.where((b) {
        switch(filter) {
          case BookingFilter.upcoming:
            return b.status == 'confirmed';
          case BookingFilter.past:
            return b.status == 'completed';
          case BookingFilter.cancelled:
            return b.status == 'cancelled';
          case BookingFilter.all:
            return true;
        }
      }).toList(),
      totalCount: 100,
      page: page,
      pageSize: 10,
    );
  }

  Future<PaginatedResult<AdBanner>> getBanners({int page = 1}) async {
    await Future.delayed(const Duration(seconds: 1));
    return PaginatedResult<AdBanner>(
      items: List.generate(10, (i) => AdBanner(
        id: 'banner_${page}_$i', 
        imageUrl: 'https://example.com/banner_${(page-1)*10 + i}.jpg'
      )),
      totalCount: 100,
      page: page,
      pageSize: 10,
    );
  }

  Future<void> updateUserStatus(User user) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Simulate update
  }

  Future<void> updateBookingStatus(Booking booking) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Simulate update
  }

  Future<void> updateBannerStatus(AdBanner banner) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Simulate update
  }
}

// ====================== PROVIDER ======================
class AdminProvider with ChangeNotifier {
  final AdminService _adminService;
  
  // Data state
  PaginatedResult<User>? _usersResult;
  PaginatedResult<Booking>? _bookingsResult;
  PaginatedResult<AdBanner>? _bannersResult;
  
  // UI state
  bool _isLoading = false;
  bool _isLoadingMore = false;
  int _selectedTabIndex = 0;
  BookingFilter _currentBookingFilter = BookingFilter.all;

  AdminProvider(this._adminService);

  // Getters
  List<User> get users => _usersResult?.items ?? [];
  List<Booking> get bookings => _bookingsResult?.items ?? [];
  List<AdBanner> get banners => _bannersResult?.items ?? [];
  
  bool get hasMoreUsers => _usersResult?.hasMore ?? false;
  bool get hasMoreBookings => _bookingsResult?.hasMore ?? false;
  bool get hasMoreBanners => _bannersResult?.hasMore ?? false;
  
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  int get selectedTabIndex => _selectedTabIndex;
  BookingFilter get currentBookingFilter => _currentBookingFilter;

  // Core methods
  Future<void> loadInitialData() async {
    _isLoading = true;
    notifyListeners();

    try {
      _usersResult = await _adminService.getUsers();
      _bookingsResult = await _adminService.getBookings(filter: _currentBookingFilter);
      _bannersResult = await _adminService.getBanners();
    } catch (e, stack) {
      throw AdminServiceException(
        message: 'Failed to load initial data',
        error: e,
        stackTrace: stack,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshData() async {
    try {
      await loadInitialData();
    } catch (e, stack) {
      throw AdminServiceException(
        message: 'Refresh failed',
        error: e,
        stackTrace: stack,
      );
    }
  }

  // Pagination methods
  Future<void> loadMoreUsers() async {
    if (!hasMoreUsers || _isLoadingMore) return;
    
    _isLoadingMore = true;
    notifyListeners();

    try {
      final newResult = await _adminService.getUsers(
        page: _usersResult!.page + 1,
      );
      
      _usersResult = _usersResult!.copyWith(
        items: [..._usersResult!.items, ...newResult.items],
        page: newResult.page,
        totalCount: newResult.totalCount,
      );
    } catch (e, stack) {
      throw AdminServiceException(
        message: 'Failed to load more users',
        error: e,
        stackTrace: stack,
      );
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<void> loadMoreBookings() async {
    if (!hasMoreBookings || _isLoadingMore) return;
    
    _isLoadingMore = true;
    notifyListeners();

    try {
      final newResult = await _adminService.getBookings(
        page: _bookingsResult!.page + 1,
        filter: _currentBookingFilter,
      );
      
      _bookingsResult = _bookingsResult!.copyWith(
        items: [..._bookingsResult!.items, ...newResult.items],
        page: newResult.page,
        totalCount: newResult.totalCount,
      );
    } catch (e, stack) {
      throw AdminServiceException(
        message: 'Failed to load more bookings',
        error: e,
        stackTrace: stack,
      );
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<void> loadMoreBanners() async {
    if (!hasMoreBanners || _isLoadingMore) return;
    
    _isLoadingMore = true;
    notifyListeners();

    try {
      final newResult = await _adminService.getBanners(
        page: _bannersResult!.page + 1,
      );
      
      _bannersResult = _bannersResult!.copyWith(
        items: [..._bannersResult!.items, ...newResult.items],
        page: newResult.page,
        totalCount: newResult.totalCount,
      );
    } catch (e, stack) {
      throw AdminServiceException(
        message: 'Failed to load more banners',
        error: e,
        stackTrace: stack,
      );
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  // Filtering
  Future<void> setBookingFilter(BookingFilter filter) async {
    if (_currentBookingFilter == filter) return;
    
    _currentBookingFilter = filter;
    _isLoading = true;
    notifyListeners();

    try {
      _bookingsResult = await _adminService.getBookings(filter: filter);
    } catch (e, stack) {
      throw AdminServiceException(
        message: 'Failed to apply booking filter',
        error: e,
        stackTrace: stack,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // UI actions
  void setTabIndex(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }

  // Update methods
  Future<bool> updateUserStatus(User user) async {
    try {
      await _adminService.updateUserStatus(user);
      await refreshData();
      return true;
    } catch (e, stack) {
      throw AdminServiceException(
        message: 'Failed to update user status',
        error: e,
        stackTrace: stack,
      );
    }
  }

  Future<bool> updateBookingStatus(Booking booking) async {
    try {
      await _adminService.updateBookingStatus(booking);
      await refreshData();
      return true;
    } catch (e, stack) {
      throw AdminServiceException(
        message: 'Failed to update booking status',
        error: e,
        stackTrace: stack,
      );
    }
  }

  Future<bool> updateBannerStatus(AdBanner banner) async {
    try {
      await _adminService.updateBannerStatus(banner);
      await refreshData();
      return true;
    } catch (e, stack) {
      throw AdminServiceException(
        message: 'Failed to update banner status',
        error: e,
        stackTrace: stack,
      );
    }
  }
}