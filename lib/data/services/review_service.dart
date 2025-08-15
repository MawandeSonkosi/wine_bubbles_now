// lib/data/services/review_service.dart
import 'package:wine_bubbles_now/core/app_logger.dart';
import 'package:wine_bubbles_now/data/models/review.dart';
import 'package:wine_bubbles_now/data/repositories/review_repository.dart';


class ReviewService {
  final ReviewRepository _reviewRepository;

  ReviewService(this._reviewRepository);

  Future<List<Review>> getWineReviews(int wineId) async {
    try {
      final reviews = await _reviewRepository.getWineReviews(wineId);
      AppLogger.debug('Fetched ${reviews.length} reviews for wine $wineId');
      return reviews;
    } catch (e) {
      AppLogger.error('Failed to fetch wine reviews',  e);
      rethrow;
    }
  }

  Future<Review> submitReview(Review review) async {
    try {
      final newReview = await _reviewRepository.createReview(review);
      AppLogger.debug('Submitted review ${newReview.id}');
      return newReview;
    } catch (e) {
      AppLogger.error('Failed to submit review',  e);
      rethrow;
    }
  }

  Future<double> getAverageRating(int wineId) async {
    try {
      final rating = await _reviewRepository.getAverageRating(wineId);
      AppLogger.debug('Fetched average rating $rating for wine $wineId');
      return rating;
    } catch (e) {
      AppLogger.error('Failed to fetch average rating',  e);
      rethrow;
    }
  }
}