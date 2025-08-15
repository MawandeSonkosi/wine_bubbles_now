import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/data/models/wine.dart';
import 'package:wine_bubbles_now/features/wines/wines.dart'; // contains mockWines

// Provide mock list of all wines
final winesProvider = Provider<List<Wine>>((ref) => mockWines);

// Provide a single wine by ID from mock data
final wineByIdProvider = Provider.family<Wine, int>((ref, id) {
  return mockWines.firstWhere(
        (wine) => wine.id == id,
    orElse: () => throw Exception('Wine not found'),
  );
});

// Provide wines by category from mock data
final winesByCategoryProvider = Provider.family<List<Wine>, String>((ref, category) {
  return mockWines
      .where((wine) => wine.category.toLowerCase() == category.toLowerCase())
      .toList();
});

// Provide featured wines (e.g. based on a tag or filter)
final featuredWinesProvider = Provider<List<Wine>>((ref) {
  // You could customize the condition to reflect real "featured" logic
  return mockWines.take(3).toList();
});