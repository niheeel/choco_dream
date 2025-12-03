import 'package:flutter/material.dart';
import '../models/chocolate_model.dart';

class ChocolateProvider extends ChangeNotifier {
  ChocolateCustom? _currentCustomization;
  List<ChocolateCustom> _savedChocolates = [];
  bool _isLoading = false;

  ChocolateCustom? get currentCustomization => _currentCustomization;
  List<ChocolateCustom> get savedChocolates => _savedChocolates;
  bool get isLoading => _isLoading;

  double get estimatedPrice {
    if (_currentCustomization == null) return 15.0;
    double basePrice = 15.0;
    if (_currentCustomization!.flavor != 'vanille') basePrice += 2.0;
    if (_currentCustomization!.coating != 'dark') basePrice += 1.5;
    if (_currentCustomization!.filling != 'ganache') basePrice += 1.0;
    if (_currentCustomization!.package != 'standard') basePrice += 3.0;
    return basePrice;
  }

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

  void updateChocolateType(String type) {
    if (_currentCustomization != null) {
      _currentCustomization = _currentCustomization!.copyWith(type: type);
      _updatePrice();
      notifyListeners();
    }
  }

  void updateChocolateBase(String base) {
    if (_currentCustomization != null) {
      _currentCustomization = _currentCustomization!.copyWith(base: base);
      _updatePrice();
      notifyListeners();
    }
  }

  void updateChocolateFlavor(String flavor) {
    if (_currentCustomization != null) {
      _currentCustomization = _currentCustomization!.copyWith(flavor: flavor);
      _updatePrice();
      notifyListeners();
    }
  }

  void updateChocolateCoating(String coating) {
    if (_currentCustomization != null) {
      _currentCustomization = _currentCustomization!.copyWith(coating: coating);
      _updatePrice();
      notifyListeners();
    }
  }

  void updateChocolateFilling(String filling) {
    if (_currentCustomization != null) {
      _currentCustomization = _currentCustomization!.copyWith(filling: filling);
      _updatePrice();
      notifyListeners();
    }
  }

  void updateChocolatePackage(String package) {
    if (_currentCustomization != null) {
      _currentCustomization = _currentCustomization!.copyWith(package: package);
      _updatePrice();
      notifyListeners();
    }
  }

  void updateChocolateMessage(String message) {
    if (_currentCustomization != null) {
      _currentCustomization = _currentCustomization!.copyWith(message: message);
      notifyListeners();
    }
  }

  void _updatePrice() {
    if (_currentCustomization != null) {
      _currentCustomization = _currentCustomization!.copyWith(
        price: estimatedPrice,
      );
    }
  }

  Future<void> saveCustomization(String userId) async {
    if (_currentCustomization == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      _savedChocolates.add(_currentCustomization!);
      await Future.delayed(const Duration(milliseconds: 500));
    } catch (e) {
      print('Erreur lors de la sauvegarde : $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchSavedChocolates(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 500));
    } catch (e) {
      print('Erreur lors de la récupération : $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void resetCustomization(String userId) {
    initializeCustomization(userId);
  }
}
