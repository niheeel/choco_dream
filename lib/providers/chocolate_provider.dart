import 'package:flutter/material.dart';
import '../models/chocolate_model.dart';

class ChocolateProvider extends ChangeNotifier {
  ChocolateCustom? _currentCustomization;
  List<ChocolateCustom> _savedChocolates = [];
  bool _isLoading = false;

  ChocolateCustom? get currentCustomization => _currentCustomization;
  List<ChocolateCustom> get savedChocolates => _savedChocolates;
  bool get isLoading => _isLoading;

  /// -------------------------------------------------------
  /// 🔥 CALCUL DU PRIX
  /// -------------------------------------------------------
  double get estimatedPrice {
    if (_currentCustomization == null) return 15.0;
    double basePrice = 15.0;

    if (_currentCustomization!.flavor != 'vanille') basePrice += 2.0;
    if (_currentCustomization!.coating != 'dark') basePrice += 1.5;
    if (_currentCustomization!.filling != 'ganache') basePrice += 1.0;
    if (_currentCustomization!.package != 'standard') basePrice += 3.0;

    return basePrice;
  }

  /// -------------------------------------------------------
  /// 🔥 INITIALISATION D'UN NOUVEAU CHOCOLAT
  /// -------------------------------------------------------
  void initializeCustomization(String userId) {
    _currentCustomization = ChocolateCustom(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: 'dark',
      base: 'coeur',
      flavor: 'vanille',
      coating: 'dark',
      filling: 'ganache',
      package: 'standard',
      message: '',
      price: 15.0,
      userId: userId,
      createdAt: DateTime.now(),
    );

    notifyListeners();
  }

  /// -------------------------------------------------------
  /// 🔥 MISES À JOUR DES OPTIONS
  /// -------------------------------------------------------

  void updateChocolateType(String type) {
    _currentCustomization =
        _currentCustomization?.copyWith(type: type);
    _updatePrice();
    notifyListeners();
  }

  void updateChocolateBase(String base) {
    _currentCustomization =
        _currentCustomization?.copyWith(base: base);
    _updatePrice();
    notifyListeners();
  }

  void updateChocolateFlavor(String flavor) {
    _currentCustomization =
        _currentCustomization?.copyWith(flavor: flavor);
    _updatePrice();
    notifyListeners();
  }

  void updateChocolateCoating(String coating) {
    _currentCustomization =
        _currentCustomization?.copyWith(coating: coating);
    _updatePrice();
    notifyListeners();
  }

  void updateChocolateFilling(String filling) {
    _currentCustomization =
        _currentCustomization?.copyWith(filling: filling);
    _updatePrice();
    notifyListeners();
  }

  void updateChocolatePackage(String package) {
    _currentCustomization =
        _currentCustomization?.copyWith(package: package);
    _updatePrice();
    notifyListeners();
  }

  void updateChocolateMessage(String message) {
    _currentCustomization =
        _currentCustomization?.copyWith(message: message);
    notifyListeners();
  }

  /// -------------------------------------------------------
  /// 🔥 MISE À JOUR DU PRIX
  /// -------------------------------------------------------
  void _updatePrice() {
    _currentCustomization =
        _currentCustomization?.copyWith(price: estimatedPrice);
  }

  /// -------------------------------------------------------
  /// 🔥 RESET
  /// -------------------------------------------------------
  void resetCustomization(String userId) {
    initializeCustomization(userId);
  }
}
