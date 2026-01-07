import '../core/api/api_client.dart';
import '../core/api/api_endpoints.dart';
import '../models/review.dart';

class ReviewService {
  final ApiClient _apiClient = ApiClient.instance;

  /// Get all reviews (Admin)
  Future<List<Review>> getAllReviews() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.reviews);
      final List<dynamic> data = response.data;
      return data.map((e) => Review.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get review by ID
  Future<Review> getReviewById(int id) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.reviewById(id));
      return Review.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Get reviews by product
  Future<List<Review>> getReviewsByProduct(int productId) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.reviewsByProduct(productId),
      );
      final List<dynamic> data = response.data;
      return data.map((e) => Review.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get approved reviews by product
  Future<List<Review>> getApprovedReviews(int productId) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.approvedReviews(productId),
      );
      final List<dynamic> data = response.data;
      return data.map((e) => Review.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get reviews by rating
  Future<List<Review>> getReviewsByRating(int productId, int rating) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.reviewsByRating(productId, rating),
      );
      final List<dynamic> data = response.data;
      return data.map((e) => Review.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get average rating
  Future<double> getAverageRating(int productId) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.averageRating(productId),
      );
      return (response.data as num).toDouble();
    } catch (e) {
      return 0.0;
    }
  }

  /// Get review count
  Future<int> getReviewCount(int productId) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.reviewCount(productId),
      );
      return response.data as int;
    } catch (e) {
      return 0;
    }
  }

  /// Get reviews by user
  Future<List<Review>> getReviewsByUser(int userId) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.reviewsByUser(userId),
      );
      final List<dynamic> data = response.data;
      return data.map((e) => Review.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Create review
  Future<Review> createReview({
    required int userId,
    required int productId,
    int? orderId,
    required int rating,
    String? comment,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.reviews,
        data: {
          'userId': userId,
          'productId': productId,
          'orderId': orderId,
          'rating': rating,
          'comment': comment,
        },
      );
      return Review.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Update review
  Future<Review> updateReview(int id, Review review) async {
    try {
      final response = await _apiClient.put(
        ApiEndpoints.reviewById(id),
        data: review.toJson(),
      );
      return Review.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Update review status (Admin)
  Future<Review> updateReviewStatus(int id, String status) async {
    try {
      final response = await _apiClient.put(
        ApiEndpoints.reviewStatus(id),
        queryParameters: {'status': status},
      );
      return Review.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Delete review
  Future<void> deleteReview(int id) async {
    try {
      await _apiClient.delete(ApiEndpoints.reviewById(id));
    } catch (e) {
      rethrow;
    }
  }
}
