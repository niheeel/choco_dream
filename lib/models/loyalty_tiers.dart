import 'package:flutter/material.dart';

class LoyaltyTier {
  final String id;
  final String name;
  final int minPoints;
  final double discountPercentage;
  final List<String> benefits;
  final String badgeIcon;

  const LoyaltyTier({
    required this.id,
    required this.name,
    required this.minPoints,
    required this.discountPercentage,
    required this.benefits,
    required this.badgeIcon,
  });
}

class LoyaltyTiers {
  static const List<LoyaltyTier> tiers = [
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
        'Livraison gratuite',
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
        'Accès VIP',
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
        'Cadeaux exclusifs',
      ],
      badgeIcon: '💎',
    ),
  ];

  /// Retourne le palier actuel selon les points
  static LoyaltyTier getTier(int points) {
    LoyaltyTier current = tiers.first;
    for (final tier in tiers) {
      if (points >= tier.minPoints) {
        current = tier;
      }
    }
    return current;
  }

  /// Points restants pour atteindre le prochain palier
  static int pointsToNextTier(int points) {
    for (final tier in tiers) {
      if (points < tier.minPoints) {
        return tier.minPoints - points;
      }
    }
    return 0; // déjà au max
  }

  /// Prochain palier (ou null si déjà au max)
  static LoyaltyTier? getNextTier(int points) {
    for (final tier in tiers) {
      if (points < tier.minPoints) {
        return tier;
      }
    }
    return null;
  }
}
