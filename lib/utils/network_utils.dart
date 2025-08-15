// lib/utils/network_utils.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:wine_bubbles_now/core/constants.dart';



class NetworkUtils {
  static Map<String, String> getHeaders({
    String? token,
    String contentType = 'application/json',
  }) {
    final headers = {
      'Content-Type': contentType,
      'Accept': 'application/json',
    };

    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }

  static dynamic parseResponse(http.Response response) {
    final responseString = utf8.decode(response.bodyBytes);
    return json.decode(responseString);
  }

  static String getErrorMessage(dynamic error) {
    if (error is http.ClientException) {
      return error.message;
    } else if (error is String) {
      return error;
    } else {
      return 'An unexpected error occurred';
    }
  }

  static bool isSuccessStatusCode(int statusCode) {
    return statusCode >= 200 && statusCode < 300;
  }

  static Uri buildUrl(String endpoint, {Map<String, dynamic>? queryParams}) {
    final uri = Uri.parse('${AppConstants.apiBaseUrl}/$endpoint');
    if (queryParams != null) {
      return uri.replace(queryParameters: queryParams);
    }
    return uri;
  }

  static String getFullImageUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    if (path.startsWith('http')) return path;
    return '${AppConstants.apiBaseUrl}/$path';
  }
}