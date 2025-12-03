import 'chocolate_model.dart';

class WishlistItem {
  final String id;
  final ChocolateCustom chocolate;
  final DateTime addedAt;
  bool isPriority;

  WishlistItem({
    required this.id,
    required this.chocolate,
    required this.addedAt,
    bool? isPriority,
  }) : isPriority = isPriority ?? false;

  factory WishlistItem.fromJson(Map<String, dynamic> json) {
    return WishlistItem(
      id: json['id'] as String? ?? '',
      chocolate: ChocolateCustom.fromMap(
          json['chocolate'] as Map<String, dynamic>? ?? {}),
      addedAt: json['addedAt'] != null
          ? DateTime.parse(json['addedAt'] as String)
          : DateTime.now(),
      isPriority: json['isPriority'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'chocolate': chocolate.toMap(),
      'addedAt': addedAt.toIso8601String(),
      'isPriority': isPriority,
    };
  }
}
