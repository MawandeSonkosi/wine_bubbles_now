

import 'package:wine_bubbles_now/data/models/delivery.dart';

class Driver {
  final int id;
  final String fullName;
  final String phoneNumber;
  final String? imageUrl;
  final String? vehicleInfo;
  final List<Delivery>? deliveries;

  Driver({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
    this.imageUrl,
    this.vehicleInfo,
    this.deliveries,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      id: json['id'],
      fullName: json['fullName'],
      phoneNumber: json['phoneNumber'],
      imageUrl: json['imageUrl'],
      vehicleInfo: json['vehicleInfo'],
      deliveries: json['deliveries'] != null
          ? List<Delivery>.from(
          json['deliveries'].map((x) => Delivery.fromJson(x)))
          : null,
    );
  }
}