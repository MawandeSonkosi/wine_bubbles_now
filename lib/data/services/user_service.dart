// lib/data/services/user_service.dart
import 'package:wine_bubbles_now/core/app_logger.dart';
import 'package:wine_bubbles_now/data/models/user.dart';
import 'package:wine_bubbles_now/data/repositories/user_repository.dart';


class UserService {
  final UserRepository _userRepository;

  UserService(this._userRepository);

  Future<User> getUserProfile(int userId) async {
    try {
      final user = await _userRepository.getUser(userId);
      AppLogger.debug('Fetched profile for user ${user.id}');
      return user;
    } catch (e) {
      AppLogger.error('Failed to fetch user profile',  e);
      rethrow;
    }
  }

  Future<User> updateUserProfile(User user) async {
    try {
      final updatedUser = await _userRepository.updateUser(user);
      AppLogger.debug('Updated profile for user ${updatedUser.id}');
      return updatedUser;
    } catch (e) {
      AppLogger.error('Failed to update user profile',  e);
      rethrow;
    }
  }

  Future<User> updateProfileImage(int userId, String imagePath) async {
    try {
      final user = await _userRepository.updateProfileImage(userId, imagePath);
      AppLogger.debug('Updated profile image for user ${user.id}');
      return user;
    } catch (e) {
      AppLogger.error('Failed to update profile image',  e);
      rethrow;
    }
  }
}