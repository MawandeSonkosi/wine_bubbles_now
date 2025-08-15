// lib/data/repositories/wine_repository.dart
import 'package:wine_bubbles_now/data/models/wine.dart';
import 'package:wine_bubbles_now/data/repositories/base_repository.dart';

class WineRepository extends BaseRepository {
  WineRepository(super.apiService);

  Future<List<Wine>> getWines() async {
    final response = await apiService.get('wines');
    return (response as List).map((json) => Wine.fromJson(json)).toList();
  }

  Future<Wine> getWineById(int id) async {
    final response = await apiService.get('wines/$id');
    return Wine.fromJson(response);
  }

  Future<List<Wine>> getWinesByFarm(int farmId) async {
    final response = await apiService.get('wines?farmId=$farmId');
    return (response as List).map((json) => Wine.fromJson(json)).toList();
  }

  Future<List<Wine>> getFeaturedWines() async {
    final response = await apiService.get('wines/featured');
    return (response as List).map((json) => Wine.fromJson(json)).toList();
  }
}