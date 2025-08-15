import 'package:wine_bubbles_now/data/models/wine.dart';

class AddOn {
  final int id;
  final String name;
  final double price;
  final String? imageUrl;
  final String? description;
  final String category;

  AddOn({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    this.imageUrl,
    this.description,
  });

  factory AddOn.fromJson(Map<String, dynamic> json) {
    return AddOn(
      id: json['id'],
      name: json['name'],
      price: json['price']?.toDouble() ?? 0.0,
      category: json['category'] ?? 'Uncategorized',
      imageUrl: json['imageUrl'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'category': category,
      'imageUrl': imageUrl,
      'description': description,
    };
  }

  Wine toWine() {
    return Wine(
      id: this.id,
      name: this.name,
      price: this.price,
      type: 'Add-On',
      description: this.description ?? 'Premium add-on for your wine experience',
      imageUrl: this.imageUrl ?? 'assets/images/default_addon.png',
      category: this.category,
      isAddOn: true,
      originalAddOnCategory: this.category,
    );
  }
}