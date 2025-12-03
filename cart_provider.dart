import 'package:flutter/material.dart';
import '../models/cart_item_model.dart';
import '../models/chocolate_model.dart';

class CartProvider extends ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => _items;
  int get itemCount => _items.length;

  double get totalPrice {
    return _items.fold(0, (sum, item) => sum + item.totalPrice);
  }

  void addToCart(ChocolateCustom chocolate) {
    CartItem? existingItem = _items.firstWhereOrNull(
      (item) => item.chocolateId == chocolate.id,
    );

    if (existingItem != null) {
      existingItem = existingItem.copyWith(quantity: existingItem.quantity + 1);
      int index = _items.indexWhere((item) => item.chocolateId == chocolate.id);
      _items[index] = existingItem;
    } else {
      _items.add(CartItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        chocolateId: chocolate.id,
        type: chocolate.type,
        base: chocolate.base,
        flavor: chocolate.flavor,
        coating: chocolate.coating,
        filling: chocolate.filling,
        package: chocolate.package,
        message: chocolate.message,
        price: chocolate.price,
        quantity: 1,
      ));
    }

    notifyListeners();
  }

  void removeFromCart(String chocolateId) {
    _items.removeWhere((item) => item.chocolateId == chocolateId);
    notifyListeners();
  }

  void updateQuantity(String chocolateId, int quantity) {
    CartItem? item = _items.firstWhereOrNull(
      (item) => item.chocolateId == chocolateId,
    );

    if (item != null) {
      if (quantity > 0) {
        int index = _items.indexOf(item);
        _items[index] = item.copyWith(quantity: quantity);
      } else {
        removeFromCart(chocolateId);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  List<CartItem> getCartItems() {
    return _items;
  }
}

extension on List<CartItem> {
  CartItem? firstWhereOrNull(bool Function(CartItem) test) {
    try {
      return firstWhere(test);
    } catch (e) {
      return null;
    }
  }
}
