// lib/data/repositories/review_repository.dart
import 'package:wine_bubbles_now/data/models/review.dart';
import 'package:wine_bubbles_now/data/repositories/base_repository.dart';

class ReviewRepository extends BaseRepository {
  ReviewRepository(super.apiService);

  Future<List<Review>> getWineReviews(int wineId) async {
    final response = await apiService.get('reviews?wineId=$wineId');
    return (response as List).map((json) => Review.fromJson(json)).toList();
  }

  Future<Review> createReview(Review review) async {
    final response = await apiService.post('reviews', review.toJson());
    return Review.fromJson(response);
  }

  Future<double> getAverageRating(int wineId) async {
    final response = await apiService.get('reviews/average?wineId=$wineId');
    return response['averageRating']?.toDouble() ?? 0.0;
  }
}