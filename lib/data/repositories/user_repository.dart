// lib/data/repositories/user_repository.dart
import 'package:wine_bubbles_now/data/models/user.dart';
import 'package:wine_bubbles_now/data/repositories/base_repository.dart';

class UserRepository extends BaseRepository {
  UserRepository(super.apiService);

  Future<User> getUser(int id) async {
    final response = await apiService.get('users/$id');
    return User.fromJson(response);
  }

  Future<User> updateUser(User user) async {
    final response = await apiService.put(
        'users/${user.id}',
        user.toJson()
    );
    return User.fromJson(response);
  }

  Future<User> updateProfileImage(int userId, String imagePath) async {
    final response = await apiService.post(
        'users/$userId/profile-image',
        {'imagePath': imagePath}
    );
    return User.fromJson(response);
  }
}