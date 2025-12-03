class Review {
  final String id;
  final String userId;
  final String chocolateId;
  final String title;
  final String content;
  final double rating;
  int helpfulCount;
  final DateTime createdAt;

  Review({
    required this.id,
    required this.userId,
    required this.chocolateId,
    required this.title,
    required this.content,
    required this.rating,
    int? helpfulCount,
    required this.createdAt,
  }) : helpfulCount = helpfulCount ?? 0;

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] as String? ?? '',
      userId: json['userId'] as String? ?? '',
      chocolateId: json['chocolateId'] as String? ?? '',
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      rating: (json['rating'] as num? ?? 0.0).toDouble(),
      helpfulCount: json['helpfulCount'] as int? ?? 0,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'chocolateId': chocolateId,
      'title': title,
      'content': content,
      'rating': rating,
      'helpfulCount': helpfulCount,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
