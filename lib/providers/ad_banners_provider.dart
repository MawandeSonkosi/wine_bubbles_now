import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/data/models/ad_banner.dart';
import 'package:wine_bubbles_now/providers/ad_banner_service_provider.dart';

final adBannersProvider = FutureProvider<List<AdBanner>>((ref) async {
  final service = ref.read(adBannerServiceProvider);
  return await service.getActiveBanners();
});
