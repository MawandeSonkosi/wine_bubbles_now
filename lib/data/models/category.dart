class WineCategory {
  final String id;
  final String name;
  final String imageUrl;
  final String description;
  final int? wineCount; // Add wineCount as a nullable integer

  WineCategory({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.description,
    this.wineCount, // Make wineCount optional in the constructor
  });

  factory WineCategory.fromJson(Map<String, dynamic> json) {
    return WineCategory(
      id: json['id'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      description: json['description'],
      wineCount: json['wineCount'], // Parse wineCount from JSON
    );
  }
}