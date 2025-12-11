import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/chocolate_model.dart';

class CartProvider extends ChangeNotifier {
  final supabase = Supabase.instance.client;

  /// -------------------------------------------------------
  /// 🔥 AJOUT AU PANIER — Enregistrement direct dans Supabase
  /// -------------------------------------------------------
  Future<void> addToCart(ChocolateCustom chocolate) async {
    final user = supabase.auth.currentUser;
    if (user == null) return;

    await supabase.from('cart_items').insert({
      'user_id': user.id,
      'chocolate_typ': chocolate.type,
      'base': chocolate.base,
      'flavor': chocolate.flavor,
      'coating': chocolate.coating,
      'garnish': chocolate.filling,
      'packaging': chocolate.package,
      'message': chocolate.message,
      'price': chocolate.price,
    });

    notifyListeners();
  }

  /// -------------------------------------------------------
  /// 🔥 SUPPRIMER UN ITEM
  /// -------------------------------------------------------
  Future<void> removeFromCart(String id) async {
    await supabase.from('cart_items').delete().eq('id', id);
    notifyListeners();
  }

  /// -------------------------------------------------------
  /// 🔥 METTRE À JOUR LA QUANTITÉ (si tu ajoutes la colonne plus tard)
  /// -------------------------------------------------------
  Future<void> updateQuantity(String id, int quantity) async {
    await supabase.from('cart_items').update({
      'quantity': quantity,
    }).eq('id', id);

    notifyListeners();
  }

  /// -------------------------------------------------------
  /// 🔥 VIDER LE PANIER ENTIER
  /// -------------------------------------------------------
  Future<void> clearCart() async {
    final user = supabase.auth.currentUser;
    if (user == null) return;

    await supabase.from('cart_items').delete().eq('user_id', user.id);
    notifyListeners();
  }
}
