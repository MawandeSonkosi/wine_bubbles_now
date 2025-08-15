import 'package:wine_bubbles_now/data/models/category.dart';
import 'package:wine_bubbles_now/data/services/api_service.dart';

class CategoryRepository {
  final ApiService _apiService;

  CategoryRepository(this._apiService);

  Future<List<WineCategory>> getCategories({int? parentId}) async {
    try {
      final queryParams = parentId != null ? {'parentId': parentId.toString()} : null;

      // Use ApiService get method to fetch data
      final data = await _apiService.get('/categories', queryParams: queryParams);

      // Assuming the API returns a list of JSON objects
      return (data as List).map((json) => WineCategory.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Error fetching categories: $e');
    }
  }
}
