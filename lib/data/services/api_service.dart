// lib/data/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:wine_bubbles_now/core/constants.dart';
import 'package:wine_bubbles_now/utils/network_utils.dart';

class ApiService {
  final String baseUrl;
  final http.Client client;

  ApiService({required this.client, this.baseUrl = AppConstants.apiBaseUrl});

  Future<dynamic> get(String endpoint, {Map<String, dynamic>? queryParams}) async {
    try {
      final uri = NetworkUtils.buildUrl(endpoint, queryParams: queryParams);
      final response = await client.get(uri).timeout(AppConstants.apiTimeout);

      if (response.statusCode == 200) {
        return NetworkUtils.parseResponse(response);
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: ${NetworkUtils.getErrorMessage(e)}');
    }
  }

  Future<dynamic> post(String endpoint, dynamic data) async {
    try {
      final uri = NetworkUtils.buildUrl(endpoint);
      final response = await client.post(
        uri,
        headers: NetworkUtils.getHeaders(),
        body: json.encode(data),
      ).timeout(AppConstants.apiTimeout);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return NetworkUtils.parseResponse(response);
      } else {
        throw Exception('Failed to post data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: ${NetworkUtils.getErrorMessage(e)}');
    }
  }

  Future<dynamic> put(String endpoint, dynamic data) async {
    try {
      final uri = NetworkUtils.buildUrl(endpoint);
      final response = await client.put(
        uri,
        headers: NetworkUtils.getHeaders(),
        body: json.encode(data),
      ).timeout(AppConstants.apiTimeout);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return NetworkUtils.parseResponse(response);
      } else {
        throw Exception('Failed to update data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: ${NetworkUtils.getErrorMessage(e)}');
    }
  }

  Future<void> delete(String endpoint) async {
    try {
      final uri = NetworkUtils.buildUrl(endpoint);
      final response = await client.delete(
        uri,
        headers: NetworkUtils.getHeaders(),
      ).timeout(AppConstants.apiTimeout);

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception('Failed to delete data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: ${NetworkUtils.getErrorMessage(e)}');
    }
  }

}