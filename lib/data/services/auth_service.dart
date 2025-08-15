// lib/data/services/auth_service.dart

import 'package:wine_bubbles_now/core/app_logger.dart';
import 'package:wine_bubbles_now/data/repositories/auth_repository.dart';
import 'package:wine_bubbles_now/data/models/user.dart';

class AuthService {
  final AuthRepository _authRepository;

  AuthService(this._authRepository);

  Future<User> login(String email, String password) async {
    try {
      final user = await _authRepository.login(email, password);
      AppLogger.debug('User logged in: ${user.email}');
      return user;
    } catch (e, stackTrace) {
      AppLogger.error('Login failed for $email', e, stackTrace);
      rethrow;
    }
  }

  Future<User> register(User user, String password) async {
    try {
      final newUser = await _authRepository.register(user, password);
      AppLogger.debug('User registered: ${newUser.email}');
      return newUser;
    } catch (e, stackTrace) {
      AppLogger.error(
        'Registration failed for ${user.email}',
        e,
        stackTrace,
      );
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      await _authRepository.logout();
      AppLogger.debug('User logged out');
    } catch (e, stackTrace) {
      AppLogger.error('Logout failed', e, stackTrace);
      rethrow;
    }
  }

  Future<User> refreshSession(String refreshToken) async {
    try {
      final user = await _authRepository.refreshToken(refreshToken);
      AppLogger.debug('Session refreshed for: ${user.email}');
      return user;
    } catch (e, stackTrace) {
      AppLogger.error('Session refresh failed', e, stackTrace);
      rethrow;
    }
  }
}