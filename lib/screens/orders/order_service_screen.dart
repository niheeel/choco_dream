import 'package:supabase_flutter/supabase_flutter.dart';

/// Service responsable de la gestion des commandes (backend côté Flutter).
class OrderService {
  static final SupabaseClient _client = Supabase.instance.client;

  /// Crée une commande pour l'utilisateur connecté à partir des éléments
  /// présents dans la table `cart_items`.
  ///
  /// - Récupère les items du panier
  /// - Calcule le total
  /// - Insère une ligne dans `orders`
  /// - Vide la table `cart_items` pour cet utilisateur
  /// - Retourne l'ID de la commande créée
  static Future<String> createOrderForCurrentUser() async {
    final user = _client.auth.currentUser;

    if (user == null) {
      throw Exception('Utilisateur non connecté');
    }

    // 1) Récupération du panier de l'utilisateur
    final dynamic cartResponse = await _client
        .from('cart_items')
        .select()
        .eq('user_id', user.id);

    final List<dynamic> rawItems = cartResponse as List<dynamic>;

    if (rawItems.isEmpty) {
      throw Exception('Votre panier est vide');
    }

    // 2) Casting propre + calcul du total
    final List<Map<String, dynamic>> cartItems =
        rawItems.cast<Map<String, dynamic>>();

    double total = 0;
    for (final item in cartItems) {
      final dynamic price = item['price'];
      if (price is num) {
        total += price.toDouble();
      }
    }

    // 3) Préparation du JSON à stocker dans la colonne `items` (jsonb)
    final List<Map<String, dynamic>> orderItems = cartItems.map((item) {
      return {
        'id': item['id'],
        'chocolate_type': item['chocolate_type'],
        'base': item['base'],
        'flavor': item['flavor'],
        'coating': item['coating'],
        'garnish': item['garnish'],
        'packaging': item['packaging'],
        'message': item['message'],
        'price': item['price'],
        'created_at': item['created_at'],
      };
    }).toList();

    // 4) Insertion dans la table `orders` + retour de l'ID
    final dynamic insertResponse = await _client
        .from('orders')
        .insert({
          'user_id': user.id,
          'total': total,
          'status': 'pending',
          'payment_method': 'cod', // Paiement à la livraison
          'items': orderItems,
        })
        .select('id')
        .single();

    final String orderId = insertResponse['id'] as String;

    // 5) Vidage du panier de cet utilisateur
    await _client.from('cart_items').delete().eq('user_id', user.id);

    return orderId;
  }

  /// Récupère la liste des commandes de l'utilisateur connecté.
  /// Utile pour l'écran d'historique des commandes.
  static Future<List<Map<String, dynamic>>> getOrdersForCurrentUser() async {
    final user = _client.auth.currentUser;

    if (user == null) {
      throw Exception('Utilisateur non connecté');
    }

    final dynamic response = await _client
        .from('orders')
        .select()
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    return (response as List).cast<Map<String, dynamic>>();
  }

  /// (Optionnel) Récupérer une commande précise par ID.
  /// Tu peux l'utiliser plus tard si tu veux un écran "détails de la commande".
  static Future<Map<String, dynamic>> getOrderById(String orderId) async {
    final dynamic response = await _client
        .from('orders')
        .select()
        .eq('id', orderId)
        .single();

    return response as Map<String, dynamic>;
  }
}
