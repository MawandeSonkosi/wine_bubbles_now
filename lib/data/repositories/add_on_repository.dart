// lib/data/repositories/add_on_repository.dart
import 'package:wine_bubbles_now/data/models/add_on.dart';
import 'package:wine_bubbles_now/data/repositories/base_repository.dart';

class AddOnRepository extends BaseRepository {
  AddOnRepository(super.apiService);

  Future<List<AddOn>> getAddOns() async {
    final response = await apiService.get('addons');
    return (response as List).map((json) => AddOn.fromJson(json)).toList();
  }

  Future<List<AddOn>> getAddOnsByCategory(String category) async {
    final response = await apiService.get('addons?category=$category');
    return (response as List).map((json) => AddOn.fromJson(json)).toList();
  }
}