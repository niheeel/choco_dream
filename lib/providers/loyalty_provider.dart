import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/loyalty_user.dart';
import '../models/loyalty_tiers.dart';

class LoyaltyProvider extends ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;

  LoyaltyUser? _user;
  bool _isLoading = false;

  LoyaltyUser? get user => _user;
  bool get isLoading => _isLoading;

  LoyaltyTier get currentTier =>
      LoyaltyTiers.getTier(_user?.totalPoints ?? 0);

  int get pointsToNextTier =>
      LoyaltyTiers.pointsToNextTier(_user?.totalPoints ?? 0);

  LoyaltyTier? get nextTier =>
      LoyaltyTiers.getNextTier(_user?.totalPoints ?? 0);

  /// Charger les infos fidélité depuis la table `users`
  Future<void> loadUserLoyalty() async {
    _isLoading = true;
    notifyListeners();

    final current = _supabase.auth.currentUser;
    if (current == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    final data = await _supabase
        .from('users')
        .select()
        .eq('id', current.id)
        .single();

    _user = LoyaltyUser(
      id: current.id,
      totalPoints: data['loyaltyPoints'] ?? 0,
      totalSpent: (data['total_spent'] as num?)?.toDouble() ?? 0.0,
      completedOrders: data['completed_orders'] ?? 0,
      currentTierIndex: data['currentTierIndex'] ?? 0,
    );

    _isLoading = false;
    notifyListeners();
  }

  /// Ajouter des points après une commande + mettre à jour les stats
  Future<void> applyOrderLoyalty(double amount) async {
    final current = _supabase.auth.currentUser;
    if (current == null) return;

    // On rafraîchit d'abord la version actuelle en BDD
    final data = await _supabase
        .from('users')
        .select()
        .eq('id', current.id)
        .single();

    final int currentPoints = data['loyaltyPoints'] ?? 0;
    final double currentSpent =
        (data['total_spent'] as num?)?.toDouble() ?? 0.0;
    final int currentOrders = data['completed_orders'] ?? 0;

    // 1 DZD = 1 point
    final int earned = amount.toInt();

    final int newPoints = currentPoints + earned;
    final double newSpent = currentSpent + amount;
    final int newOrders = currentOrders + 1;

    // calcul du nouveau palier
    final LoyaltyTier newTier = LoyaltyTiers.getTier(newPoints);
    final int newTierIndex =
        LoyaltyTiers.tiers.indexWhere((t) => t.id == newTier.id);

    await _supabase.from('users').update({
      'loyaltyPoints': newPoints,
      'total_spent': newSpent,
      'completed_orders': newOrders,
      'currentTierIndex': newTierIndex,
      'lastPointsUpdate': DateTime.now().toIso8601String(),
    }).eq('id', current.id);

    // Mettre à jour le modèle local
    _user = LoyaltyUser(
      id: current.id,
      totalPoints: newPoints,
      totalSpent: newSpent,
      completedOrders: newOrders,
      currentTierIndex: newTierIndex,
    );

    notifyListeners();
  }
}
