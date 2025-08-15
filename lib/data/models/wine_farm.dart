
import 'package:wine_bubbles_now/data/models/wine.dart';

class WineFarm {
  final int id;
  final String name;
  final String description;
  final String location;
  final String? videoUrl;
  final String imageUrl;
  final List<Wine>? wines;

  WineFarm({
    required this.id,
    required this.name,
    required this.description,
    required this.location,
    this.videoUrl,
    required this.imageUrl,
    this.wines,
  });

  factory WineFarm.fromJson(Map<String, dynamic> json) {
    return WineFarm(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      location: json['location'],
      videoUrl: json['videoUrl'],
      imageUrl: json['imageUrl'],
      wines: json['wines'] != null
          ? List<Wine>.from(
          json['wines'].map((x) => Wine.fromJson(x)))
          : null,
    );
  }
}