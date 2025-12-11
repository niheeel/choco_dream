import 'package:flutter/material.dart';
import '../models/user_model.dart' as mymodel;
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthProvider extends ChangeNotifier {
  mymodel.User? _user;
  bool _isLoading = false;
  String? _error;
  bool _isLoggedIn = false;

  mymodel.User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _isLoggedIn;

  // ⭐ AJOUT — getters pratiques
  String get userEmail => _user?.email ?? '';
  String get userName => _user?.name ?? 'Utilisateur';
  String get userPhone => _user?.phone ?? '';
  String get userAddress => _user?.address ?? '';

  // SIGNUP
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
      final authResponse = await Supabase.instance.client.auth.signUp(
        email: email,
        password: password,
      );

      final user = authResponse.user;

      if (user == null) {
        _error = 'Impossible de créer le compte';
      } else {
        await Supabase.instance.client.from('users').insert({
          'id': user.id,
          'email': email,
          'name': name,
          'phone': phone,
          'address': '',
          'loyaltyPoints': 0,
        });

        _user = mymodel.User(
          id: user.id,
          email: email,
          name: name,
          phone: phone,
          address: '',
          createdAt: DateTime.now(),
        );

        _isLoggedIn = true;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // LOGIN
  Future<void> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final authResponse =
          await Supabase.instance.client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      final user = authResponse.user;

      if (user == null) {
        _error = 'Email ou mot de passe incorrect';
      } else {
        final data = await Supabase.instance.client
            .from('users')
            .select()
            .eq('id', user.id)
            .single();

        final userMap = data as Map<String, dynamic>;

        _user = mymodel.User.fromMap(userMap);
        _isLoggedIn = true;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // UPDATE PROFILE
  Future<void> updateProfile({
    required String name,
    required String phone,
    required String address,
  }) async {
    if (_user == null) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await Supabase.instance.client
          .from('users')
          .update({
            'name': name,
            'phone': phone,
            'address': address,
          })
          .eq('id', _user!.id);

      _user = _user!.copyWith(
        name: name,
        phone: phone,
        address: address,
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void logout() {
    _isLoggedIn = false;
    _user = null;
    Supabase.instance.client.auth.signOut();
    notifyListeners();
  }
}
