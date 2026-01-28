import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:salma/services/api_service.dart';

class AuthProvider with ChangeNotifier {
  String? _token;
  bool _isLoading = false;
  String? _error;

  String? get token => _token;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _token != null;

  final ApiService _apiService = ApiService();

  AuthProvider() {
    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token');
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Check for locally registered user first
      final prefs = await SharedPreferences.getInstance();
      final localUsername = prefs.getString('registered_username');
      final localPassword = prefs.getString('registered_password');

      if (username == localUsername && password == localPassword) {
        // Simulate successful login for locally registered user
        const token = 'fake_local_token_for_simulation';
        _token = token;
        await prefs.setString('token', token);
        _isLoading = false;
        notifyListeners();
        return true;
      }

      final token = await _apiService.login(username, password);
      _token = token;
      await prefs.setString('token', token);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(
    String username,
    String password,
    String email,
    String firstname,
    String lastname,
  ) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.register(
        username,
        password,
        email,
        firstname,
        lastname,
        '0000000000',
      );

      // Save credentials locally for simulation
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('registered_username', username);
      await prefs.setString('registered_password', password);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    notifyListeners();
  }
}
