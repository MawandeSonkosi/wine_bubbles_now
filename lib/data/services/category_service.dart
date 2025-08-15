// data/services/category_service.dart
import 'package:wine_bubbles_now/data/models/category.dart';
import 'package:wine_bubbles_now/data/repositories/category_repository.dart';

class CategoryService {
  final CategoryRepository _repository;

  CategoryService(this._repository);

  Future<List<WineCategory>> getMainCategories() async {
    try {
      return await _repository.getCategories(parentId: null);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<WineCategory>> getSubcategories(int parentId) async {
    try {
      return await _repository.getCategories(parentId: parentId);
    } catch (e) {
      rethrow;
    }
  }
}