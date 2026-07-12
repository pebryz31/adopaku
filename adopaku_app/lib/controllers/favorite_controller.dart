import 'package:flutter/material.dart';
import '../services/auth_storage_service.dart';

/// Controller untuk mengelola daftar kucing favorit pengguna.
/// Data favorit disimpan secara persisten melalui Local Storage
/// (SharedPreferences) sehingga tetap ada walau aplikasi ditutup.
class FavoriteController extends ChangeNotifier {
  final AuthStorageService _storage = AuthStorageService();

  List<String> _favoriteIds = [];

  List<String> get favoriteIds => _favoriteIds;

  Future<void> loadFavorites() async {
    _favoriteIds = await _storage.getFavoriteIds();
    notifyListeners();
  }

  bool isFavorite(String catId) => _favoriteIds.contains(catId);

  Future<void> toggleFavorite(String catId) async {
    if (_favoriteIds.contains(catId)) {
      _favoriteIds.remove(catId);
    } else {
      _favoriteIds.add(catId);
    }
    await _storage.saveFavoriteIds(_favoriteIds);
    notifyListeners();
  }
}
