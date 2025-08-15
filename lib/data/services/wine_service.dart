// lib/data/services/wine_service.dart
import 'package:wine_bubbles_now/core/app_logger.dart';
import 'package:wine_bubbles_now/data/models/wine.dart';
import 'package:wine_bubbles_now/data/repositories/wine_repository.dart';

class WineService {
  final WineRepository _wineRepository;

  WineService(this._wineRepository);

  Future<List<Wine>> getWines() async {
    try {
      final wines = await _wineRepository.getWines();
      AppLogger.debug('Fetched ${wines.length} wines');
      return wines;
    } catch (e) {
      AppLogger.error('Failed to fetch wines',  e);
      rethrow;
    }
  }

  Future<List<Wine>> getWinesByFarm(int farmId) async {
    try {
      final wines = await _wineRepository.getWinesByFarm(farmId);
      AppLogger.debug('Fetched ${wines.length} wines for farm $farmId');
      return wines;
    } catch (e) {
      AppLogger.error('Failed to fetch wines by farm',  e);
      rethrow;
    }
  }

  Future<List<Wine>> getFeaturedWines() async {
    try {
      final wines = await _wineRepository.getFeaturedWines();
      AppLogger.debug('Fetched ${wines.length} featured wines');
      return wines;
    } catch (e) {
      AppLogger.error('Failed to fetch featured wines',  e);
      rethrow;
    }
  }

  Future<Wine> getWineDetails(int wineId) async {
    try {
      final wine = await _wineRepository.getWineById(wineId);
      AppLogger.debug('Fetched details for wine ${wine.id}');
      return wine;
    } catch (e) {
      AppLogger.error('Failed to fetch wine details',  e);
      rethrow;
    }
  }
}