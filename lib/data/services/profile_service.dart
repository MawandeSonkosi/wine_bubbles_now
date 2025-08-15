// data/services/profile_service.dart
import 'package:wine_bubbles_now/data/models/booking.dart';
import 'package:wine_bubbles_now/data/models/user.dart';
import 'package:wine_bubbles_now/data/repositories/profile_repository.dart';

class ProfileService {
  final ProfileRepository _repository;

  ProfileService(this._repository);

  Future<User> getUserProfile() async {
    return await _repository.getUserProfile();
  }

  Future<List<Booking>> getUserBookings() async {
    return await _repository.getUserBookings();
  }

  Future<User> updateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    return await _repository.updateProfile(
      name: name,
      email: email,
      phone: phone,
    );
  }
}