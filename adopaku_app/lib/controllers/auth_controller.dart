import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_storage_service.dart';

/// Controller (Provider ChangeNotifier) yang mengelola state autentikasi:
/// status login, data user, serta proses login/signup/logout.
/// Bertugas menjembatani View dengan Service (Model layer untuk data).
class AuthController extends ChangeNotifier {
  final AuthStorageService _storage = AuthStorageService();

  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _errorMessage;
  UserModel? _currentUser;

  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UserModel? get currentUser => _currentUser;

  /// Dipanggil saat aplikasi start untuk mengecek sesi login tersimpan.
  Future<void> checkSession() async {
    _isLoggedIn = await _storage.isLoggedIn();
    if (_isLoggedIn) {
      final name = await _storage.getUserName() ?? 'Pengguna';
      final email = await _storage.getUserEmail() ?? '-';
      _currentUser = UserModel(name: name, email: email);
    }
    notifyListeners();
  }

  Future<bool> login({required String email, required String password}) async {
    _setLoading(true);
    _errorMessage = null;

    await Future.delayed(const Duration(milliseconds: 700)); // simulasi network

    if (email.trim().isEmpty || password.trim().isEmpty) {
      _errorMessage = 'Email dan kata sandi wajib diisi';
      _setLoading(false);
      return false;
    }
    if (!email.contains('@')) {
      _errorMessage = 'Format email tidak valid';
      _setLoading(false);
      return false;
    }
    if (password.length < 6) {
      _errorMessage = 'Kata sandi minimal 6 karakter';
      _setLoading(false);
      return false;
    }

    final name = email.split('@').first;
    await _storage.saveLoginSession(name: name, email: email);
    _currentUser = UserModel(name: name, email: email);
    _isLoggedIn = true;
    _setLoading(false);
    return true;
  }

  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _errorMessage = null;

    await Future.delayed(const Duration(milliseconds: 700));

    if (name.trim().isEmpty || email.trim().isEmpty || password.trim().isEmpty) {
      _errorMessage = 'Semua kolom wajib diisi';
      _setLoading(false);
      return false;
    }
    if (password.length < 6) {
      _errorMessage = 'Kata sandi minimal 6 karakter';
      _setLoading(false);
      return false;
    }

    await _storage.saveLoginSession(name: name, email: email);
    _currentUser = UserModel(name: name, email: email);
    _isLoggedIn = true;
    _setLoading(false);
    return true;
  }

  Future<void> logout() async {
    await _storage.clearSession();
    _isLoggedIn = false;
    _currentUser = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
