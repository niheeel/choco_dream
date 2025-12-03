import 'package:flutter/material.dart';
import '../models/loyalty_model.dart';

class LoyaltyProvider extends ChangeNotifier {
  late UserLoyaltyProfile _userProfile;

  final List<LoyaltyTier> loyaltyTiers = [
    LoyaltyTier(
      id: 'bronze',
      name: 'Bronze',
      minPoints: 0,
      discountPercentage: 0,
      benefits: ['Accès basique', '1% de points par achat'],
      badgeIcon: '🥉',
    ),
    LoyaltyTier(
      id: 'silver',
      name: 'Silver',
      minPoints: 500,
      discountPercentage: 5,
      benefits: [
        '5% de réduction',
        '2% de points par achat',
        'Livraison gratuite'
      ],
      badgeIcon: '🥈',
    ),
    LoyaltyTier(
      id: 'gold',
      name: 'Gold',
      minPoints: 1500,
      discountPercentage: 10,
      benefits: [
        '10% de réduction',
        '3% de points',
        'Livraison gratuite',
        'Accès VIP'
      ],
      badgeIcon: '🥇',
    ),
    LoyaltyTier(
      id: 'platinum',
      name: 'Platinum',
      minPoints: 3000,
      discountPercentage: 15,
      benefits: [
        '15% de réduction',
        '5% de points',
        'Livraison gratuite',
        'Service VIP 24/7',
        'Cadeaux exclusifs'
      ],
      badgeIcon: '💎',
    ),
  ];

  LoyaltyProvider() {
    _userProfile = UserLoyaltyProfile(
      userId: 'user123',
      lastPointsUpdate: DateTime.now(),
    );
  }

  UserLoyaltyProfile get userProfile => _userProfile;

  LoyaltyTier get currentTier => loyaltyTiers[_userProfile.currentTierIndex];

  int get pointsToNextTier {
    if (_userProfile.currentTierIndex < loyaltyTiers.length - 1) {
      return loyaltyTiers[_userProfile.currentTierIndex + 1].minPoints -
          _userProfile.totalPoints;
    }
    return 0;
  }

  void addPoints(int points) {
    _userProfile.totalPoints += points;
    _updateTierStatus();
    notifyListeners();
  }

  void _updateTierStatus() {
    for (int i = loyaltyTiers.length - 1; i >= 0; i--) {
      if (_userProfile.totalPoints >= loyaltyTiers[i].minPoints) {
        _userProfile.currentTierIndex = i;
        break;
      }
    }
  }

  void addReward(LoyaltyReward reward) {
    _userProfile.unredeemedRewards.add(reward);
    notifyListeners();
  }

  void redeemReward(String rewardId) {
    final index =
        _userProfile.unredeemedRewards.indexWhere((r) => r.id == rewardId);
    if (index != -1) {
      _userProfile.unredeemedRewards[index].isRedeemed = true;
      notifyListeners();
    }
  }

  void recordOrder(double amount) {
    _userProfile.completedOrders++;
    _userProfile.totalSpent += amount;
    int pointsEarned = (amount * 10).toInt();
    addPoints(pointsEarned);
  }

  double getDiscountAmount(double totalPrice) {
    return totalPrice * (currentTier.discountPercentage / 100);
  }
}
