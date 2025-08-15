class Delivery {
  final int id;
  final String address;
  final DateTime? scheduledTime;
  final String status;
  final int bookingId;
  final int? driverId;

  Delivery({
    required this.id,
    required this.address,
    this.scheduledTime,
    required this.status,
    required this.bookingId,
    this.driverId,
  });

  factory Delivery.fromJson(Map<String, dynamic> json) {
    return Delivery(
      id: json['id'],
      address: json['address'],
      scheduledTime: json['scheduledTime'] != null
          ? DateTime.parse(json['scheduledTime'])
          : null,
      status: json['status'],
      bookingId: json['bookingId'],
      driverId: json['driverId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'address': address,
      'scheduledTime': scheduledTime?.toIso8601String(),
      'status': status,
      'bookingId': bookingId,
      'driverId': driverId,
    };
  }
}