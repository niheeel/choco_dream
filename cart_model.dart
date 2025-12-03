import 'cart_item_model.dart';

class Cart {
  final String id;
  final String userId;
  final List<CartItem> items;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Cart({
    required this.id,
    required this.userId,
    required this.items,
    required this.createdAt,
    this.updatedAt,
  });

  double get totalPrice =>
      items.fold(0, (sum, item) => sum + item.totalPrice);

  factory Cart.fromJson(Map<String, dynamic> json) {
    return Cart(
      id: json['id'] as String? ?? '',
      userId: json['userId'] as String? ?? '',
      items: (json['items'] as List?)
              ?.map((item) => CartItem.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'items': items.map((item) => item.toMap()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}

extension on CartItem {
  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] as String? ?? '',
      chocolateId: json['chocolateId'] as String? ?? '',
      type: json['type'] as String? ?? 'dark',
      base: json['base'] as String? ?? 'coeur',
      flavor: json['flavor'] as String? ?? 'vanille',
      coating: json['coating'] as String? ?? 'dark',
      filling: json['filling'] as String? ?? 'ganache',
      package: json['package'] as String? ?? 'standard',
      message: json['message'] as String? ?? '',
      price: (json['price'] as num? ?? 0.0).toDouble(),
      quantity: json['quantity'] as int? ?? 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'chocolateId': chocolateId,
      'type': type,
      'base': base,
      'flavor': flavor,
      'coating': coating,
      'filling': filling,
      'package': package,
      'message': message,
      'price': price,
      'quantity': quantity,
    };
  }
}
