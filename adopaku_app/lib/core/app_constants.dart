/// Konstanta terkait koneksi API dan penyimpanan lokal.
class ApiConstants {
  ApiConstants._();

  // TheCatAPI (https://thecatapi.com) - API publik gratis.
  // DEMO-API-KEY dapat dipakai untuk testing dengan rate-limit terbatas.
  // Untuk penggunaan produksi, daftar API key gratis sendiri di thecatapi.com
  static const String baseUrl = 'https://api.thecatapi.com/v1';

  // Ganti dengan API key gratis milikmu dari https://thecatapi.com/signup
  // untuk rate-limit yang lebih tinggi. DEMO-API-KEY dipakai sebagai default
  // agar aplikasi tetap bisa langsung dijalankan tanpa setup tambahan.
  static const String apiKey = 'DEMO-API-KEY';
}

class StorageKeys {
  StorageKeys._();

  static const String isLoggedIn = 'is_logged_in';
  static const String userName = 'user_name';
  static const String userEmail = 'user_email';
  static const String authToken = 'auth_token';
  static const String favoriteCatIds = 'favorite_cat_ids';
}
