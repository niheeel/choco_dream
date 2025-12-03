import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _error;
  bool _isLoggedIn = false;

  // Données de test
  final Map<String, String> _users = {
    'test@example.com': 'password123',
  };

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;
  bool get isLoggedIn => _isLoggedIn;

  Future<void> signup({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Vérifier si l'utilisateur existe déjà
      if (_users.containsKey(email)) {
        _error = 'Cet email est déjà utilisé';
        throw Exception('Email already exists');
      }

      // Ajouter l'utilisateur
      _users[email] = password;

      _user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        name: name,
        phone: phone,
        address: '',
        createdAt: DateTime.now(),
      );

      _isLoggedIn = true;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Vérifier les identifiants
      if (!_users.containsKey(email)) {
        _error = 'Email non trouvé';
        throw Exception('User not found');
      }

      if (_users[email] != password) {
        _error = 'Mot de passe incorrect';
        throw Exception('Wrong password');
      }

      _user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        name: 'User ${email.split('@')[0]}',
        phone: '+212 6 XX XX XX XX',
        address: '',
        createdAt: DateTime.now(),
      );

      _isLoggedIn = true;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _user = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  Future<void> updateProfile({
    required String name,
    required String phone,
    required String address,
  }) async {
    if (_user == null) return;

    try {
      _user = _user!.copyWith(
        name: name,
        phone: phone,
        address: address,
      );
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
  }
}
