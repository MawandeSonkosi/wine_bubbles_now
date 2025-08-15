import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/core/routes.dart';
import 'package:wine_bubbles_now/features/wine_farms/wine_farm_provider.dart';
import 'package:wine_bubbles_now/widgets/wine_card.dart';

class CategoryWinesScreen extends ConsumerWidget {
  final String categoryId;

  const CategoryWinesScreen({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wineFarmsAsync = ref.watch(wineFarmProvider(0));

    return Scaffold(
      appBar: AppBar(title: Text('${categoryId.capitalize()} Wines')),
      body: wineFarmsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
        data: (wineFarm) {
          // Check if wineFarm.wines is not null before calling where
          final categoryWines = (wineFarm.wines ?? [])
              .where((wine) => wine.category.toLowerCase() == categoryId.toLowerCase())
              .toList();

          if (categoryWines.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.wine_bar, size: 48),
                  const SizedBox(height: 16),
                  Text('No ${categoryId.toLowerCase()} wines available'),
                ],
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.8,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: categoryWines.length,
            itemBuilder: (context, index) {
              final wine = categoryWines[index];
              return WineCard(
                wine: wine,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.wineDetail,
                  arguments: {'id': wine.id},
                ),
              );
            },
          );
        },
      ),
    );
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
}