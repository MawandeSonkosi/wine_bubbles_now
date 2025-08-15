// lib/providers/ad_banner_service_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/data/services/ad_banner_service.dart';
import 'package:wine_bubbles_now/providers/ad_banner_repository_provider.dart';

final adBannerServiceProvider = Provider<AdBannerService>((ref) {
  final repository = ref.read(adBannerRepositoryProvider);
  return AdBannerService(repository); // ✅ Provide required argument
});
