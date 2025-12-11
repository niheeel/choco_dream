class LoyaltyUser {
  final String id;
  final int totalPoints;
  final double totalSpent;
  final int completedOrders;
  final int currentTierIndex;

  const LoyaltyUser({
    required this.id,
    required this.totalPoints,
    required this.totalSpent,
    required this.completedOrders,
    required this.currentTierIndex,
  });

  LoyaltyUser copyWith({
    String? id,
    int? totalPoints,
    double? totalSpent,
    int? completedOrders,
    int? currentTierIndex,
  }) {
    return LoyaltyUser(
      id: id ?? this.id,
      totalPoints: totalPoints ?? this.totalPoints,
      totalSpent: totalSpent ?? this.totalSpent,
      completedOrders: completedOrders ?? this.completedOrders,
      currentTierIndex: currentTierIndex ?? this.currentTierIndex,
    );
  }
}
