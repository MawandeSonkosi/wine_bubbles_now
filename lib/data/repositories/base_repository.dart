// lib/data/repositories/base_repository.dart


import 'package:wine_bubbles_now/data/services/api_service.dart';

abstract class BaseRepository {
  final ApiService apiService;

  BaseRepository(this.apiService);
}