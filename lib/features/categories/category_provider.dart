import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/data/models/category.dart';

final categoriesProvider = FutureProvider<List<WineCategory>>((ref) async {
  await Future.delayed(const Duration(seconds: 1));

  return [
    WineCategory(
      id: 'red',
      name: 'BREAKFAST',
      imageUrl: 'assets/categories/breakfast.jpg',
      description: 'Full-bodied red wines',
    ),
    WineCategory(
      id: 'white',
      name: 'LUNCH',
      imageUrl: 'assets/categories/lunch.jpeg',
      description: 'Crisp and refreshing white wines',
    ),
    WineCategory(
      id: 'sparkling',
      name: 'EVENTS',
      imageUrl: 'assets/categories/events.jpeg',
      description: 'Celebratory sparkling wines',
    ),
    WineCategory(
      id: 'rose',
      name: 'DINNER',
      imageUrl: 'assets/categories/dinner.jpeg',
      description: 'Delicate rosé wines',
    ),
    WineCategory(
      id: 'dessert',
      name: 'BUSINESS',
      imageUrl: 'assets/categories/business.jpeg',
      description: 'Sweet dessert wines',
    ),
  ];
});