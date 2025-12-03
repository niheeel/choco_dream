import 'package:flutter/material.dart';
import '../models/wishlist_model.dart';
import '../models/chocolate_model.dart';

class WishlistProvider extends ChangeNotifier {
  final List<WishlistItem> _wishlistItems = [];

  List<WishlistItem> get wishlistItems => _wishlistItems;
  int get wishlistCount => _wishlistItems.length;

  void addToWishlist(ChocolateCustom chocolate) {
    final existingIndex = _wishlistItems.indexWhere(
      (item) => item.chocolate.id == chocolate.id,
    );

    if (existingIndex == -1) {
      _wishlistItems.add(
        WishlistItem(
          id: DateTime.now().toString(),
          chocolate: chocolate,
          addedAt: DateTime.now(),
        ),
      );
    }
    notifyListeners();
  }

  void removeFromWishlist(String chocolateId) {
    _wishlistItems.removeWhere((item) => item.chocolate.id == chocolateId);
    notifyListeners();
  }

  void togglePriority(String chocolateId) {
    final index = _wishlistItems.indexWhere(
      (item) => item.chocolate.id == chocolateId,
    );
    if (index != -1) {
      _wishlistItems[index].isPriority = !_wishlistItems[index].isPriority;
      notifyListeners();
    }
  }

  bool isInWishlist(String chocolateId) {
    return _wishlistItems.any((item) => item.chocolate.id == chocolateId);
  }

  void clearWishlist() {
    _wishlistItems.clear();
    notifyListeners();
  }
}
