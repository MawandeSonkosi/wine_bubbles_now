// lib/data/repositories/ad_banner_repository.dart
import 'package:wine_bubbles_now/data/models/ad_banner.dart';
import 'package:wine_bubbles_now/data/repositories/base_repository.dart';

class AdBannerRepository extends BaseRepository {
  AdBannerRepository(super.apiService);

  Future<List<AdBanner>> getAdBanners() async {
    final response = await apiService.get('ad-banners');
    return (response as List).map((json) => AdBanner.fromJson(json)).toList();
  }

  Future<List<AdBanner>> getBannersByLocation(String location) async {
    final response = await apiService.get('ad-banners?location=$location');
    return (response as List).map((json) => AdBanner.fromJson(json)).toList();
  }



}