import 'package:flutter/material.dart';
import 'package:wine_bubbles_now/data/models/ad_banner.dart';
import 'package:wine_bubbles_now/data/models/category.dart';
import 'package:wine_bubbles_now/data/models/wine.dart';
import 'package:wine_bubbles_now/data/services/ad_banner_service.dart';
import 'package:wine_bubbles_now/data/services/category_service.dart';
import 'package:wine_bubbles_now/data/services/wine_service.dart';

class HomeProvider with ChangeNotifier {
  final AdBannerService _adBannerService;
  final CategoryService _categoryService;
  final WineService _wineService;

  bool _isLoading = false;
  bool _hasError = false;
  String? _errorMessage;
  List<AdBanner> _adBanners = [];
  List<WineCategory> _categories = [];
  List<Wine> _featuredWines = [];

  HomeProvider({
    required AdBannerService adBannerService,
    required CategoryService categoryService,
    required WineService wineService,
  })  : _adBannerService = adBannerService,
        _categoryService = categoryService,
        _wineService = wineService;

  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  String? get errorMessage => _errorMessage;
  List<AdBanner> get adBanners => _adBanners;
  List<WineCategory> get categories => _categories;
  List<Wine> get featuredWines => _featuredWines;

  Future<void> loadData() async {
    _isLoading = true;
    _hasError = false;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _adBannerService.getActiveBanners(),
        _categoryService.getMainCategories(),
        _wineService.getFeaturedWines(),
      ]);

      _adBanners = results[0] as List<AdBanner>;
      _categories = results[1] as List<WineCategory>;
      _featuredWines = results[2] as List<Wine>;
    } catch (e) {
      _hasError = true;
      _errorMessage = e.toString();
      debugPrint('Error loading home data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshData() async {
    await loadData();
  }

  void onBannerTapped(AdBanner banner) {
    debugPrint('Banner tapped: ${banner.redirectUrl}');
    // Additional banner tap handling logic can be added here
  }
}
