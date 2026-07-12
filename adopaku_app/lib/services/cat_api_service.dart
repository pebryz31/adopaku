import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/app_constants.dart';
import '../models/cat_model.dart';

/// Service yang bertanggung jawab murni untuk komunikasi dengan REST API
/// (TheCatAPI). Dipisahkan dari Controller agar sesuai prinsip
/// Separation of Concerns pada arsitektur MVC.
class CatApiService {
  Future<List<CatModel>> fetchCats({int limit = 20}) async {
    final uri = Uri.parse(
      '${ApiConstants.baseUrl}/images/search?limit=$limit&has_breeds=1&order=RAND',
    );

    final response = await http.get(
      uri,
      headers: {'x-api-key': ApiConstants.apiKey},
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
      return data
          .map((item) => CatModel.fromJson(item as Map<String, dynamic>))
          .where((cat) => cat.imageUrl.isNotEmpty)
          .toList();
    } else {
      throw Exception('Gagal memuat data kucing (${response.statusCode})');
    }
  }

  Future<List<CatModel>> searchCats(String query) async {
    final cats = await fetchCats(limit: 30);
    if (query.trim().isEmpty) return cats;
    final q = query.toLowerCase();
    return cats
        .where((cat) =>
            cat.name.toLowerCase().contains(q) ||
            cat.temperament.toLowerCase().contains(q))
        .toList();
  }
}
