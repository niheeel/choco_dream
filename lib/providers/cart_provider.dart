import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/chocolate_model.dart';

class CartProvider extends ChangeNotifier {
  final SupabaseClient supabase = Supabase.instance.client;

  /// Ajoute un chocolat dans la table `cart_items` de Supabase
  /// Retourne true si succès, false si erreur
  Future<bool> addToCart(ChocolateCustom chocolate) async {
    final user = supabase.auth.currentUser;

    if (user == null) {
      debugPrint('❌ [CartProvider] Utilisateur non connecté, insertion impossible.');
      return false;
    }

    try {
      debugPrint('➡️ [CartProvider] Tentative d\'insert dans cart_items pour user ${user.id}');

      final insertedRow = await supabase
          .from('cart_items')
          .insert({
            'user_id': user.id,                // uuid
            'chocolate_type': chocolate.type,  // text
            'base': chocolate.base,            // text
            'flavor': chocolate.flavor,        // text
            'coating': chocolate.coating,      // text
            'garnish': chocolate.filling,      // text
            'packaging': chocolate.package,    // text
            'message': chocolate.message,      // text
            'price': chocolate.price,          // numeric
          })
          .select()
          .single();

      debugPrint('✅ [CartProvider] Insert OK : $insertedRow');

      notifyListeners();
      return true;
    } on PostgrestException catch (e) {
      debugPrint('❌ [CartProvider] PostgrestException : ${e.message}');
      debugPrint('   code: ${e.code}, details: ${e.details}, hint: ${e.hint}');
      return false;
    } catch (e, st) {
      debugPrint('❌ [CartProvider] Erreur inconnue : $e');
      debugPrint('STACKTRACE:\n$st');
      return false;
    }
  }
}
