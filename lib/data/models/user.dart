class User {
  final int id;
  final String fullName;
  final String email;
  final String phoneNumber;
  final bool isSubscribed;
  final bool isAdmin;
  final String? imageUrl;
  final List<int>? bookings;
  final List<int>? reviews;
  final int? loyaltyPoints;

  User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.isSubscribed,
    required this.isAdmin,
    this.imageUrl,
    this.bookings,
    this.reviews,
    this.loyaltyPoints,
  });

  User copyWith({
    int? id,
    String? fullName,
    String? email,
    String? phoneNumber,
    bool? isSubscribed,
    bool? isAdmin,
    String? imageUrl,
    List<int>? bookings,
    List<int>? reviews,
    int? loyaltyPoints, // ✅ Add here
  }) {
    return User(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isSubscribed: isSubscribed ?? this.isSubscribed,
      isAdmin: isAdmin ?? this.isAdmin,
      imageUrl: imageUrl ?? this.imageUrl,
      bookings: bookings ?? this.bookings,
      reviews: reviews ?? this.reviews,
      loyaltyPoints: loyaltyPoints ?? this.loyaltyPoints, // ✅ Add here
    );
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      fullName: json['fullName'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String? ?? '',
      isSubscribed: json['isSubscribed'] as bool,
      isAdmin: json['isAdmin'] as bool,
      imageUrl: json['imageUrl'] as String?,
      bookings: json['bookings'] != null ? List<int>.from(json['bookings']) : null,
      reviews: json['reviews'] != null ? List<int>.from(json['reviews']) : null,
      loyaltyPoints: json['loyaltyPoints'] as int?, // ✅ Add here
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'isSubscribed': isSubscribed,
      'isAdmin': isAdmin,
      'imageUrl': imageUrl,
      'bookings': bookings,
      'reviews': reviews,
      'loyaltyPoints': loyaltyPoints, // ✅ Add here
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is User &&
              runtimeType == other.runtimeType &&
              id == other.id &&
              fullName == other.fullName &&
              email == other.email &&
              phoneNumber == other.phoneNumber &&
              isSubscribed == other.isSubscribed &&
              isAdmin == other.isAdmin &&
              imageUrl == other.imageUrl &&
              bookings == other.bookings &&
              reviews == other.reviews &&
              loyaltyPoints == other.loyaltyPoints; // ✅ Add here

  @override
  int get hashCode =>
      id.hashCode ^
      fullName.hashCode ^
      email.hashCode ^
      phoneNumber.hashCode ^
      isSubscribed.hashCode ^
      isAdmin.hashCode ^
      imageUrl.hashCode ^
      bookings.hashCode ^
      reviews.hashCode ^
      loyaltyPoints.hashCode; // ✅ Add here
}
