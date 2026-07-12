import 'package:flutter/material.dart';
import '../models/cat_model.dart';
import '../services/cat_api_service.dart';

enum CatLoadStatus { initial, loading, success, error }

/// Controller yang mengelola state daftar kucing hasil integrasi REST API,
/// termasuk loading state, error handling, dan pencarian.
class CatController extends ChangeNotifier {
  final CatApiService _apiService = CatApiService();

  List<CatModel> _cats = [];
  CatLoadStatus _status = CatLoadStatus.initial;
  String? _errorMessage;
  String _searchQuery = '';

  List<CatModel> get cats => _cats;
  CatLoadStatus get status => _status;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;

  Future<void> loadCats() async {
    _status = CatLoadStatus.loading;
    notifyListeners();

    try {
      _cats = await _apiService.fetchCats(limit: 20);
      _status = CatLoadStatus.success;
    } catch (e) {
      _errorMessage = e.toString();
      _status = CatLoadStatus.error;
    }
    notifyListeners();
  }

  Future<void> refresh() => loadCats();

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<CatModel> get filteredCats {
    if (_searchQuery.trim().isEmpty) return _cats;
    final q = _searchQuery.toLowerCase();
    return _cats
        .where((cat) =>
            cat.name.toLowerCase().contains(q) ||
            cat.temperament.toLowerCase().contains(q))
        .toList();
  }

  CatModel? findById(String id) {
    try {
      return _cats.firstWhere((cat) => cat.id == id);
    } catch (_) {
      return null;
    }
  }
}
