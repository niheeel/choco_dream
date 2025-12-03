class User {
  final String id;
  final String email;
  final String name;
  final String phone;
  final String address;
  final int loyaltyPoints;
  final DateTime createdAt;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.phone,
    required this.address,
    int? loyaltyPoints,
    required this.createdAt,
  }) : loyaltyPoints = loyaltyPoints ?? 0;

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String? ?? '',
      email: json['email'] as String? ?? '',
      name: json['name'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      address: json['address'] as String? ?? '',
      loyaltyPoints: json['loyaltyPoints'] as int? ?? 0,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phone': phone,
      'address': address,
      'loyaltyPoints': loyaltyPoints,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  Map<String, dynamic> toJson() => toMap();

  factory User.fromMap(Map<String, dynamic> map) => User.fromJson(map);

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? phone,
    String? address,
    int? loyaltyPoints,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      loyaltyPoints: loyaltyPoints ?? this.loyaltyPoints,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
