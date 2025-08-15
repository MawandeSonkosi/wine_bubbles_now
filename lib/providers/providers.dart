import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:wine_bubbles_now/data/repositories/profile_repository.dart';
import 'package:wine_bubbles_now/data/services/api_service.dart';
import 'package:wine_bubbles_now/data/services/profile_service.dart';
import 'package:wine_bubbles_now/features/profile/profile_provider.dart';

// Theme Provider
final themeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

// Network Providers
final httpClientProvider = Provider<http.Client>((ref) => http.Client());

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService(client: ref.read(httpClientProvider));
});

// Profile Providers
final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository(ref.read(apiServiceProvider));
});

final profileServiceProvider = Provider<ProfileService>((ref) {
  return ProfileService(ref.read(profileRepositoryProvider));
});

final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  return ProfileNotifier(ref.read(profileServiceProvider))..loadUserData();
});