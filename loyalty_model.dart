class LoyaltyTier {
  final String id;
  final String name;
  final int minPoints;
  final double discountPercentage;
  final List<String> benefits;
  final String badgeIcon;

  LoyaltyTier({
    required this.id,
    required this.name,
    required this.minPoints,
    required this.discountPercentage,
    required this.benefits,
    required this.badgeIcon,
  });
}

class LoyaltyReward {
  final String id;
  final String title;
  final String description;
  final int pointsRequired;
  final String type;
  final dynamic value;
  bool isRedeemed;

  LoyaltyReward({
    required this.id,
    required this.title,
    required this.description,
    required this.pointsRequired,
    required this.type,
    required this.value,
    this.isRedeemed = false,
  });

  factory LoyaltyReward.fromJson(Map<String, dynamic> json) {
    return LoyaltyReward(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      pointsRequired: json['pointsRequired'] ?? 0,
      type: json['type'] ?? 'discount',
      value: json['value'],
      isRedeemed: json['isRedeemed'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'pointsRequired': pointsRequired,
      'type': type,
      'value': value,
      'isRedeemed': isRedeemed,
    };
  }
}

class UserLoyaltyProfile {
  final String userId;
  int totalPoints;
  int currentTierIndex;
  List<LoyaltyReward> unredeemedRewards;
  DateTime lastPointsUpdate;
  int completedOrders;
  double totalSpent;

  UserLoyaltyProfile({
    required this.userId,
    this.totalPoints = 0,
    this.currentTierIndex = 0,
    List<LoyaltyReward>? unredeemedRewards,
    required this.lastPointsUpdate,
    this.completedOrders = 0,
    this.totalSpent = 0.0,
  }) : unredeemedRewards = unredeemedRewards ?? [];

  factory UserLoyaltyProfile.fromJson(Map<String, dynamic> json) {
    return UserLoyaltyProfile(
      userId: json['userId'] ?? '',
      totalPoints: json['totalPoints'] as int? ?? 0,
      currentTierIndex: json['currentTierIndex'] as int? ?? 0,
      unredeemedRewards: (json['unredeemedRewards'] as List?)
              ?.map((r) => LoyaltyReward.fromJson(r as Map<String, dynamic>))
              .toList() ??
          [],
      lastPointsUpdate: json['lastPointsUpdate'] != null
          ? DateTime.parse(json['lastPointsUpdate'] as String)
          : DateTime.now(),
      completedOrders: json['completedOrders'] as int? ?? 0,
      totalSpent: (json['totalSpent'] as num? ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'totalPoints': totalPoints,
      'currentTierIndex': currentTierIndex,
      'unredeemedRewards': unredeemedRewards.map((r) => r.toJson()).toList(),
      'lastPointsUpdate': lastPointsUpdate.toIso8601String(),
      'completedOrders': completedOrders,
      'totalSpent': totalSpent,
    };
  }
}
