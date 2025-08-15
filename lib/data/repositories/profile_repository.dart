// data/repositories/profile_repository.dart
import 'package:wine_bubbles_now/data/models/booking.dart';
import 'package:wine_bubbles_now/data/models/user.dart';
import 'package:wine_bubbles_now/data/repositories/base_repository.dart';

class ProfileRepository extends BaseRepository {
  ProfileRepository(super.apiService);

  /// Gets the current user's profile
  Future<User> getUserProfile() async {
    final response = await apiService.get('profile');
    return User.fromJson(response);
  }

  /// Gets the current user's booking history
  Future<List<Booking>> getUserBookings() async {
    final response = await apiService.get('profile/bookings');
    return (response as List).map((json) => Booking.fromJson(json)).toList();
  }

  /// Updates the user's profile information
  Future<User> updateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    final response = await apiService.put(
      'profile',
      {
        'name': name,
        'email': email,
        'phone': phone,
      },
    );
    return User.fromJson(response);
  }

  /// Updates the user's profile picture
  Future<User> updateProfilePicture(String imagePath) async {
    final response = await apiService.post(
      'profile/picture',
      {'image': imagePath},
    );
    return User.fromJson(response);
  }

  /// Changes the user's password
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await apiService.post(
      'profile/change-password',
      {
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      },
    );
  }
}