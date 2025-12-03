import 'package:flutter/material.dart';
import '../models/review_model.dart';

class ReviewProvider extends ChangeNotifier {
  final Map<String, List<Review>> _reviewsByChocolate = {};

  List<Review> getReviewsForChocolate(String chocolateId) {
    return _reviewsByChocolate[chocolateId] ?? [];
  }

  double getAverageRating(String chocolateId) {
    final reviews = getReviewsForChocolate(chocolateId);
    if (reviews.isEmpty) return 0;
    double sum = reviews.fold(0, (prev, review) => prev + review.rating);
    return sum / reviews.length;
  }

  int getReviewCount(String chocolateId) {
    return getReviewsForChocolate(chocolateId).length;
  }

  void addReview(String chocolateId, Review review) {
    if (!_reviewsByChocolate.containsKey(chocolateId)) {
      _reviewsByChocolate[chocolateId] = [];
    }
    _reviewsByChocolate[chocolateId]!.insert(0, review);
    notifyListeners();
  }

  void updateReviewHelpful(String chocolateId, String reviewId) {
    final reviews = _reviewsByChocolate[chocolateId];
    if (reviews != null) {
      final index = reviews.indexWhere((r) => r.id == reviewId);
      if (index != -1) {
        reviews[index].helpfulCount++;
        notifyListeners();
      }
    }
  }

  void deleteReview(String chocolateId, String reviewId) {
    final reviews = _reviewsByChocolate[chocolateId];
    if (reviews != null) {
      reviews.removeWhere((r) => r.id == reviewId);
      notifyListeners();
    }
  }

  List<Review> getTopReviews(String chocolateId, {int limit = 5}) {
    final reviews = getReviewsForChocolate(chocolateId);
    reviews.sort((a, b) => b.helpfulCount.compareTo(a.helpfulCount));
    return reviews.take(limit).toList();
  }
}
