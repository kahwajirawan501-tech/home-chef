// lib/models/reviews_response.dart

class ReviewsResponse {
  final double averageRating;
  final double totalReviews; // <-- صار double
  final List<Review> reviews;

  ReviewsResponse({
    required this.averageRating,
    required this.totalReviews,
    required this.reviews,
  });

  factory ReviewsResponse.fromJson(Map<String, dynamic> json) {
    return ReviewsResponse(
      averageRating: (json['averageRating'] ?? 0).toDouble(),
      totalReviews: (json['totalReviews'] ?? 0).toDouble(), // <-- تحويل دائم إلى double
      reviews: (json['reviews'] as List<dynamic>? ?? [])
          .map((e) => Review.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'averageRating': averageRating,
    'totalReviews': totalReviews,
    'reviews': reviews.map((e) => e.toJson()).toList(),
  };

  ReviewsResponse copyWith({
    double? averageRating,
    double? totalReviews,
    List<Review>? reviews,
  }) {
    return ReviewsResponse(
      averageRating: averageRating ?? this.averageRating,
      totalReviews: totalReviews ?? this.totalReviews,
      reviews: reviews ?? this.reviews,
    );
  }
}

class Review {
  final String id;
  final String userId;
  final String chefId;
  final String mealId;
  final String mealName;
  final int mealPrice;
  final List<String> mealPhotos;
  final String mealCategoryId;
  final int rating;
  final String comment;
  final DateTime createdAt;
  final DateTime updatedAt;

  Review({
    required this.id,
    required this.userId,
    required this.chefId,
    required this.mealId,
    required this.mealName,
    required this.mealPrice,
    required this.mealPhotos,
    required this.mealCategoryId,
    required this.rating,
    required this.comment,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: (json['_id'] ?? '') as String,
      userId: (json['userId'] ?? '') as String,
      chefId: (json['chefId'] ?? '') as String,
      mealId: (json['mealId'] ?? '') as String,
      mealName: (json['mealName'] ?? '') as String,
      mealPrice: (json['mealPrice'] ?? 0) as int,
      mealPhotos: (json['mealPhotos'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      mealCategoryId: (json['mealCategoryId'] ?? '') as String,
      rating: (json['rating'] ?? 0) as int,
      comment: (json['comment'] ?? '') as String,
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'userId': userId,
    'chefId': chefId,
    'mealId': mealId,
    'mealName': mealName,
    'mealPrice': mealPrice,
    'mealPhotos': mealPhotos,
    'mealCategoryId': mealCategoryId,
    'rating': rating,
    'comment': comment,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };
}
