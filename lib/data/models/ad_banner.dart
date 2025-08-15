class AdBanner {
  final String id;
  final String imageUrl;
  final String redirectUrl;
  final String? targetCategory;
  final String? location;
  final bool isActive;

  AdBanner({
    required this.id,
    required this.imageUrl,
    required this.redirectUrl,
    this.targetCategory,
    this.location,
    this.isActive = true,
  });

  factory AdBanner.fromJson(Map<String, dynamic> json) {
    return AdBanner(
      id: json['id'],
      imageUrl: json['imageUrl'],
      redirectUrl: json['redirectUrl'],
      targetCategory: json['targetCategory'],
      location: json['location'],
      isActive: json['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'imageUrl': imageUrl,
      'redirectUrl': redirectUrl,
      'targetCategory': targetCategory,
      'location': location,
      'isActive': isActive,
    };
  }

  AdBanner copyWith({
    String? id,
    String? imageUrl,
    String? redirectUrl,
    String? targetCategory,
    String? location,
    bool? isActive,
  }) {
    return AdBanner(
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      redirectUrl: redirectUrl ?? this.redirectUrl,
      targetCategory: targetCategory ?? this.targetCategory,
      location: location ?? this.location,
      isActive: isActive ?? this.isActive,
    );
  }
}