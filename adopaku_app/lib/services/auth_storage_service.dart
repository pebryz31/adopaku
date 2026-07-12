import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/app_constants.dart';

/// Service untuk menyimpan status login, token, dan preferensi pengguna
/// (favorit) ke Local Storage menggunakan SharedPreferences.
class AuthStorageService {
  Future<void> saveLoginSession({
    required String name,
    required String email,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(StorageKeys.isLoggedIn, true);
    await prefs.setString(StorageKeys.userName, name);
    await prefs.setString(StorageKeys.userEmail, email);
    // Token dummy untuk mensimulasikan penyimpanan auth token.
    final fakeToken = base64Encode(utf8.encode('$email:${DateTime.now()}'));
    await prefs.setString(StorageKeys.authToken, fakeToken);
  }

  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(StorageKeys.isLoggedIn);
    await prefs.remove(StorageKeys.userName);
    await prefs.remove(StorageKeys.userEmail);
    await prefs.remove(StorageKeys.authToken);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(StorageKeys.isLoggedIn) ?? false;
  }

  Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(StorageKeys.userName);
  }

  Future<String?> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(StorageKeys.userEmail);
  }

  // ----- Favorit (disimpan sebagai list JSON di local storage) -----

  Future<List<String>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(StorageKeys.favoriteCatIds);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list.map((e) => e.toString()).toList();
  }

  Future<void> saveFavoriteIds(List<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(StorageKeys.favoriteCatIds, jsonEncode(ids));
  }
}
