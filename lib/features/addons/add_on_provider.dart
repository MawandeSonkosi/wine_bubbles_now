import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/data/models/add_on.dart';
import 'package:wine_bubbles_now/features/addons/add_ons.dart'; // Contains mockAddOns

// Provider for the full list of add-ons
final addOnsProvider = Provider<List<AddOn>>((ref) {
  return mockAddOns.where((addOn) => addOn.category.isNotEmpty).toList();
});

// Family provider for filtered add-ons
final filteredAddOnsProvider = Provider.family<List<AddOn>, Map<String, dynamic>>((ref, filters) {
  final allAddOns = ref.watch(addOnsProvider);
  final searchQuery = filters['searchQuery'] as String? ?? '';
  final categoryFilter = filters['category'] as String?;

  return allAddOns.where((addOn) {
    // Search matching logic
    final matchesSearch = searchQuery.isEmpty ||
        addOn.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
        (addOn.description?.toLowerCase().contains(searchQuery.toLowerCase()) ?? false);

    // Category matching logic - using the category field
    final matchesCategory = categoryFilter == null ||
        categoryFilter == 'All' ||
        addOn.category == categoryFilter;

    return matchesSearch && matchesCategory;
  }).toList();
});