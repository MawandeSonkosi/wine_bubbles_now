import 'package:wine_bubbles_now/data/models/review.dart';
import 'package:wine_bubbles_now/data/models/wine_farm.dart';

class Wine {
  final int id;
  final String name;
  final String type;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final bool isFeatured;
  final bool isAddOn;  // New field to identify add-on conversions
  final String? originalAddOnCategory;  // Preserve original add-on category

  Wine({
    required this.id,
    required this.name,
    required this.type,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.isFeatured = false,
    this.isAddOn = false,
    this.originalAddOnCategory,
  });

  factory Wine.fromJson(Map<String, dynamic> json) {
    return Wine(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      description: json['description'],
      price: json['price']?.toDouble() ?? 0.0,
      imageUrl: json['imageUrl'] ?? 'assets/images/default_wine.png',
      category: json['category'] ?? 'Other',
      isFeatured: json['isFeatured'] ?? false,
      isAddOn: json['isAddOn'] ?? false,
      originalAddOnCategory: json['originalAddOnCategory'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'category': category,
      'isFeatured': isFeatured,
      'isAddOn': isAddOn,
      'originalAddOnCategory': originalAddOnCategory,
    };
  }
}