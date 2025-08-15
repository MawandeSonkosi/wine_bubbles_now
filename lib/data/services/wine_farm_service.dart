// lib/data/services/wine_farm_service.dart
import 'package:wine_bubbles_now/core/app_logger.dart';
import 'package:wine_bubbles_now/data/models/wine_farm.dart';
import 'package:wine_bubbles_now/data/repositories/wine_farm_repository.dart';


class WineFarmService {
  final WineFarmRepository _wineFarmRepository;

  WineFarmService(this._wineFarmRepository);

  Future<List<WineFarm>> getAllWineFarms() async {
    try {
      final farms = await _wineFarmRepository.getWineFarms();
      AppLogger.debug('Fetched ${farms.length} wine farms');
      return farms;
    } catch (e) {
      AppLogger.error('Failed to fetch wine farms',  e);
      rethrow;
    }
  }

  Future<WineFarm> getWineFarmDetails(int farmId) async {
    try {
      final farm = await _wineFarmRepository.getWineFarmById(farmId);
      AppLogger.debug('Fetched details for wine farm ${farm.id}');
      return farm;
    } catch (e) {
      AppLogger.error('Failed to fetch wine farm details',  e);
      rethrow;
    }
  }

  Future<List<WineFarm>> getFeaturedWineFarms() async {
    try {
      final allFarms = await _wineFarmRepository.getWineFarms();
      final featured = allFarms.take(3).toList(); // Simplified example
      AppLogger.debug('Fetched ${featured.length} featured wine farms');
      return featured;
    } catch (e) {
      AppLogger.error('Failed to fetch featured wine farms',  e);
      rethrow;
    }
  }

  Future<List<WineFarm>> getNearbyWineFarms(double latitude, double longitude) async {
    try {
      final farms = await _wineFarmRepository.getNearbyFarms(latitude, longitude);
      AppLogger.debug('Fetched ${farms.length} nearby wine farms');
      return farms;
    } catch (e) {
      AppLogger.error('Failed to fetch nearby wine farms',  e);
      rethrow;
    }
  }
}