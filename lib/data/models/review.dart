class Review {
  final int id;
  final int rating;
  final String? comment;
  final DateTime createdAt;
  final int userId;
  final int wineId;

  Review({
    required this.id,
    required this.rating,
    this.comment,
    required this.createdAt,
    required this.userId,
    required this.wineId,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'],
      rating: json['rating'],
      comment: json['comment'],
      createdAt: DateTime.parse(json['createdAt']),
      userId: json['userId'],
      wineId: json['wineId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'rating': rating,
      'comment': comment,
      'createdAt': createdAt.toIso8601String(),
      'userId': userId,
      'wineId': wineId,
    };
  }
}