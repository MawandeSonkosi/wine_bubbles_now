// features/profile/profile_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/data/models/booking.dart';
import 'package:wine_bubbles_now/data/models/user.dart';
import 'package:wine_bubbles_now/data/services/profile_service.dart';

class ProfileState {
  final User? user;
  final List<Booking> bookings;
  final bool isLoading;
  final String? error;

  ProfileState({
    this.user,
    this.bookings = const [],
    this.isLoading = false,
    this.error,
  });

  ProfileState copyWith({
    User? user,
    List<Booking>? bookings,
    bool? isLoading,
    String? error,
  }) {
    return ProfileState(
      user: user ?? this.user,
      bookings: bookings ?? this.bookings,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class ProfileNotifier extends StateNotifier<ProfileState> {
  final ProfileService _profileService;

  ProfileNotifier(this._profileService) : super(ProfileState());

  Future<void> loadUserData() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final results = await Future.wait([
        _profileService.getUserProfile(),
        _profileService.getUserBookings(),
      ]);

      state = state.copyWith(
        user: results[0] as User,
        bookings: results[1] as List<Booking>,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> updateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final updatedUser = await _profileService.updateProfile(
        name: name,
        email: email,
        phone: phone,
      );
      state = state.copyWith(
        user: updatedUser,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      rethrow;
    }
  }
}