class CartItem {
  final String id;
  final String chocolateId;
  final String type;
  final String base;
  final String flavor;
  final String coating;
  final String filling;
  final String package;
  final String message;
  final double price;
  final int quantity;

  CartItem({
    required this.id,
    required this.chocolateId,
    required this.type,
    required this.base,
    required this.flavor,
    required this.coating,
    required this.filling,
    required this.package,
    required this.message,
    required this.price,
    required this.quantity,
  });

  double get totalPrice => price * quantity;

  CartItem copyWith({
    int? quantity,
  }) {
    return CartItem(
      id: id,
      chocolateId: chocolateId,
      type: type,
      base: base,
      flavor: flavor,
      coating: coating,
      filling: filling,
      package: package,
      message: message,
      price: price,
      quantity: quantity ?? this.quantity,
    );
  }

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

  Map<String, dynamic> toJson() => toMap();
}
