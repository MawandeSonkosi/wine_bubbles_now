// lib/data/repositories/delivery_repository.dart
import 'package:wine_bubbles_now/data/models/delivery.dart';
import 'package:wine_bubbles_now/data/repositories/base_repository.dart';

class DeliveryRepository extends BaseRepository {
  DeliveryRepository(super.apiService);

  Future<List<Delivery>> getDeliveriesByStatus(String status) async {
    final response = await apiService.get(
      'deliveries',
      queryParams: {'status': status},
    );
    return (response as List).map((json) => Delivery.fromJson(json)).toList();
  }

  Future<Delivery> updateDeliveryStatus(int id, String status) async {
    final response = await apiService.put(
      'deliveries/$id/status',
      {'status': status},
    );
    return Delivery.fromJson(response);
  }

  Future<List<Delivery>> getDeliveriesByDriver(int driverId) async {
    final response = await apiService.get(
      'deliveries',
      queryParams: {'driverId': driverId},
    );
    return (response as List).map((json) => Delivery.fromJson(json)).toList();
  }

  Future<Delivery> assignDriver(int deliveryId, int driverId) async {
    final response = await apiService.put(
      'deliveries/$deliveryId/assign',
      {'driverId': driverId},
    );
    return Delivery.fromJson(response);
  }

  Future<Delivery> getDeliveryById(int id) async {
    final response = await apiService.get('deliveries/$id');
    return Delivery.fromJson(response);
  }

  Future<List<Delivery>> getRecentDeliveries({int days = 7}) async {
    final response = await apiService.get(
      'deliveries/recent',
      queryParams: {'days': days.toString()},
    );
    return (response as List).map((json) => Delivery.fromJson(json)).toList();
  }

  Future<Delivery> createDelivery(Delivery delivery) async {
    final response = await apiService.post(
      'deliveries',
      delivery.toJson(),
    );
    return Delivery.fromJson(response);
  }
}