import 'package:wine_bubbles_now/data/models/add_on.dart';
import 'package:wine_bubbles_now/data/models/location.dart';

class Booking {
  final String id;
  final String userId;
  final String type;
  final DateTime date;
  final String time;
  final int numberOfGuests;
  final bool includesSommelier;
  final List<AddOn> addOns;
  final String specialRequest;
  final Location location;
  final double totalAmount;

  Booking({
    required this.id,
    required this.userId,
    required this.type,
    required this.date,
    required this.time,
    required this.numberOfGuests,
    required this.includesSommelier,
    required this.addOns,
    required this.specialRequest,
    required this.location,
    required this.totalAmount,
  });

  /// Added getter for cart compatibility
  double get totalPrice => totalAmount;

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      type: json['type'] ?? '',
      date: DateTime.parse(json['date']),
      time: json['time'] ?? '',
      numberOfGuests: json['numberOfGuests'] ?? 0,
      includesSommelier: json['includesSommelier'] ?? false,
      addOns: (json['addOns'] as List<dynamic>?)
          ?.map((item) => AddOn.fromJson(item))
          .toList() ??
          [],
      specialRequest: json['specialRequest'] ?? '',
      location: Location.fromJson(json['location']),
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'type': type,
      'date': date.toIso8601String(),
      'time': time,
      'numberOfGuests': numberOfGuests,
      'includesSommelier': includesSommelier,
      'addOns': addOns.map((addon) => addon.toJson()).toList(),
      'specialRequest': specialRequest,
      'location': location.toJson(),
      'totalAmount': totalAmount,
    };
  }
}
