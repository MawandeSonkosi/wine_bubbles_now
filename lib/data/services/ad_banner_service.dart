// lib/data/services/ad_banner_service.dart
import 'package:wine_bubbles_now/core/app_logger.dart';
import 'package:wine_bubbles_now/data/models/ad_banner.dart';
import 'package:wine_bubbles_now/data/repositories/ad_banner_repository.dart';

class AdBannerService {
  final AdBannerRepository _adBannerRepository;

  AdBannerService(this._adBannerRepository);

  Future<List<AdBanner>> getActiveBanners() async {
    try {
      final banners = await _adBannerRepository.getAdBanners();
      AppLogger.debug('Fetched ${banners.length} active banners');
      return banners;
    } catch (e, stackTrace) {
      AppLogger.error('Failed to fetch banners', e, stackTrace);
      rethrow;
    }
  }


  Future<List<AdBanner>> getBannersByLocation(String location) async {
    try {
      final banners = await _adBannerRepository.getBannersByLocation(location);
      AppLogger.debug('Fetched ${banners.length} banners for $location');
      return banners;
    } catch (e, stackTrace) {
      AppLogger.error('Failed to fetch banners by location', e, stackTrace);
      rethrow;
    }
  }
}