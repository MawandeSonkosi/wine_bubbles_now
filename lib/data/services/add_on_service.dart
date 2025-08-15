// lib/data/services/add_on_service.dart
import 'package:wine_bubbles_now/core/app_logger.dart';
import 'package:wine_bubbles_now/data/models/add_on.dart';
import 'package:wine_bubbles_now/data/repositories/add_on_repository.dart';

class AddOnService {
  final AddOnRepository _addOnRepository;

  AddOnService(this._addOnRepository);

  Future<List<AddOn>> getAllAddOns() async {
    try {
      final addOns = await _addOnRepository.getAddOns();
      AppLogger.debug('Fetched ${addOns.length} add-ons');
      return addOns;
    } catch (e, stackTrace) {
      AppLogger.error('Failed to fetch add-ons', e, stackTrace);
      rethrow;
    }
  }

  Future<List<AddOn>> getAddOnsByCategory(String category) async {
    try {
      final addOns = await _addOnRepository.getAddOnsByCategory(category);
      AppLogger.debug('Fetched ${addOns.length} add-ons for category $category');
      return addOns;
    } catch (e, stackTrace) {
      AppLogger.error('Failed to fetch add-ons by category', e, stackTrace);
      rethrow;
    }
  }

  Future<List<AddOn>> getPopularAddOns() async {
    try {
      final allAddOns = await _addOnRepository.getAddOns();
      final popular = allAddOns.take(5).toList(); // Simplified example
      AppLogger.debug('Fetched ${popular.length} popular add-ons');
      return popular;
    } catch (e, stackTrace) {
      AppLogger.error('Failed to fetch popular add-ons', e, stackTrace);
      rethrow;
    }
  }
}