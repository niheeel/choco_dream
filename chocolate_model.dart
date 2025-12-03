class ChocolateCustom {
  final String id;
  final String type;
  final String base;
  final String flavor;
  final String coating;
  final String filling;
  final String package;
  final String message;
  final double price;
  final String userId;
  final DateTime createdAt;

  ChocolateCustom({
    required this.id,
    required this.type,
    required this.base,
    required this.flavor,
    required this.coating,
    required this.filling,
    required this.package,
    required this.message,
    required this.price,
    required this.userId,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'base': base,
      'flavor': flavor,
      'coating': coating,
      'filling': filling,
      'package': package,
      'message': message,
      'price': price,
      'userId': userId,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ChocolateCustom.fromMap(Map<String, dynamic> map) {
    return ChocolateCustom(
      id: map['id'] ?? '',
      type: map['type'] ?? 'dark',
      base: map['base'] ?? 'coeur',
      flavor: map['flavor'] ?? 'vanille',
      coating: map['coating'] ?? 'dark',
      filling: map['filling'] ?? 'ganache',
      package: map['package'] ?? 'elegant',
      message: map['message'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      userId: map['userId'] ?? '',
      createdAt: map['createdAt'] != null
          ? (map['createdAt'] is String
              ? DateTime.parse(map['createdAt'])
              : map['createdAt'] as DateTime)
          : DateTime.now(),
    );
  }

  ChocolateCustom copyWith({
    String? type,
    String? base,
    String? flavor,
    String? coating,
    String? filling,
    String? package,
    String? message,
    double? price,
  }) {
    return ChocolateCustom(
      id: id,
      type: type ?? this.type,
      base: base ?? this.base,
      flavor: flavor ?? this.flavor,
      coating: coating ?? this.coating,
      filling: filling ?? this.filling,
      package: package ?? this.package,
      message: message ?? this.message,
      price: price ?? this.price,
      userId: userId,
      createdAt: createdAt,
    );
  }
}
