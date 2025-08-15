import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:wine_bubbles_now/data/services/api_service.dart';

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService(client: http.Client());
});
