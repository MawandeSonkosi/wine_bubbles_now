// lib/data/repositories/auth_repository.dart

import 'package:wine_bubbles_now/data/repositories/base_repository.dart';
import 'package:wine_bubbles_now/data/models/user.dart';

class AuthRepository extends BaseRepository {
  AuthRepository(super.apiService);

  Future<User> login(String email, String password) async {
    final response = await apiService.post(
        'auth/login',
        {'email': email, 'password': password}
    );
    return User.fromJson(response['user']);
  }

  Future<User> register(User user, String password) async {
    final response = await apiService.post(
        'auth/register',
        {...user.toJson(), 'password': password}
    );
    return User.fromJson(response['user']);
  }

  Future<void> logout() async {
    await apiService.post('auth/logout', {});
  }

  Future<User> refreshToken(String refreshToken) async {
    final response = await apiService.post(
        'auth/refresh',
        {'refreshToken': refreshToken}
    );
    return User.fromJson(response['user']);
  }
}