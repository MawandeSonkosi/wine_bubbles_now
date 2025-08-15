// lib/data/providers/wine_farm_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/data/models/wine_farm.dart';
import 'package:wine_bubbles_now/features/wine_farms/wine_farms.dart';

/// Provider for fetching the full list of wine farms
final wineFarmListProvider = FutureProvider<List<WineFarm>>((ref) async {
  await Future.delayed(const Duration(milliseconds: 500)); // simulate loading
  return mockWineFarms;
});

/// Provider for fetching a single wine farm by ID
final wineFarmProvider = FutureProvider.family<WineFarm, int>((ref, id) async {
  await Future.delayed(const Duration(milliseconds: 300)); // simulate loading
  return mockWineFarms.firstWhere((farm) => farm.id == id);
});
