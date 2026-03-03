import 'package:flutter/material.dart';
import '../services/firebase_service.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseService _service = FirebaseService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> login(String email, String pass) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      await _service.login(email, pass);
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> register(String email, String pass) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _service.register(email, pass);
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    await _service.logout();
  }
}