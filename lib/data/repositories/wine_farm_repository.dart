// lib/data/repositories/wine_farm_repository.dart
import 'package:wine_bubbles_now/data/models/wine_farm.dart';
import 'package:wine_bubbles_now/data/repositories/base_repository.dart';

class WineFarmRepository extends BaseRepository {
  WineFarmRepository(super.apiService);

  Future<List<WineFarm>> getWineFarms() async {
    final response = await apiService.get('winefarms');
    return (response as List).map((json) => WineFarm.fromJson(json)).toList();
  }

  Future<WineFarm> getWineFarmById(int id) async {
    final response = await apiService.get('winefarms/$id');
    return WineFarm.fromJson(response);
  }

  Future<List<WineFarm>> getNearbyFarms(double lat, double lng) async {
    final response = await apiService.get(
        'winefarms/nearby?lat=$lat&lng=$lng'
    );
    return (response as List).map((json) => WineFarm.fromJson(json)).toList();
  }
}