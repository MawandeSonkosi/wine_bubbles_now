// lib/providers/ad_banner_repository_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:wine_bubbles_now/data/repositories/ad_banner_repository.dart';
import 'package:wine_bubbles_now/data/services/api_service.dart';

// Provide ApiService
final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService(client: http.Client());
});

// Provide AdBannerRepository
final adBannerRepositoryProvider = Provider<AdBannerRepository>((ref) {
  final apiService = ref.read(apiServiceProvider);
  return AdBannerRepository(apiService);
});
