# 🐱 Adopaku — Aplikasi Adopsi Kucing

Aplikasi mobile berbasis **Flutter** untuk membantu pengguna menemukan dan mengadopsi kucing.
Dikembangkan sebagai kelanjutan dari desain UI/UX pada Ujian Tengah Semester (UTS) mata kuliah
**Mobile Computing**, dengan penambahan arsitektur aplikasi, integrasi REST API, state management,
local storage, dan fitur kamera pada Ujian Akhir Semester (UAS).

## 🔗 Tautan Desain Figma

[Adopaku — Aplikasi Adopsi Kucing (Figma)](https://www.figma.com/design/MuJnd6s4xVDDbfcVRsczdc/Adopaku-Aplikasi-Adopsi-Kucing)

> Pastikan sharing setting file Figma ini diatur ke **"Anyone with the link can view"** agar dapat diakses publik oleh dosen/penilai.

## ✨ Fitur Utama

| Fitur | Deskripsi |
|---|---|
| **Login & Sign Up** | Autentikasi pengguna dengan validasi form (mock authentication, tanpa backend eksternal) |
| **Home — Daftar Kucing** | Menampilkan daftar kucing yang diambil dari **REST API publik (TheCatAPI)**, lengkap dengan gambar, breed, umur, dan jenis kelamin |
| **Pencarian Kucing** | Cari kucing berdasarkan nama/breed atau sifat (temperament) |
| **Detail Kucing** | Halaman detail berisi foto, umur, jenis kelamin, asal, deskripsi, dan sifat kucing |
| **Ajukan Adopsi + Kamera** | Form pengajuan adopsi yang **mewajibkan pengguna mengambil foto langsung dari kamera perangkat** (`image_picker`) sebagai lampiran verifikasi |
| **Favorit** | Menyimpan kucing favorit pengguna |
| **Profil & Logout** | Menampilkan data pengguna yang login dan opsi keluar |

## 🏗️ Software Architecture — MVC

Project ini menerapkan pola **MVC (Model – View – Controller)**:

```
lib/
├── main.dart                      # Entry point + MultiProvider setup
├── core/                          # Konstanta & tema aplikasi
│   ├── app_colors.dart
│   └── app_constants.dart
├── models/                        # MODEL — struktur data
│   ├── cat_model.dart
│   └── user_model.dart
├── services/                      # Layer akses data (API & Local Storage)
│   ├── cat_api_service.dart       # Komunikasi REST API (TheCatAPI)
│   └── auth_storage_service.dart  # Wrapper SharedPreferences
├── controllers/                   # CONTROLLER — ChangeNotifier (Provider)
│   ├── auth_controller.dart
│   ├── cat_controller.dart
│   └── favorite_controller.dart
└── views/                         # VIEW — UI/Screens
    ├── screens/
    │   ├── splash_screen.dart
    │   ├── onboarding/start_screen.dart
    │   ├── auth/{login_screen, signup_screen}.dart
    │   ├── home/{home_screen, main_navigation, chat_placeholder_screen}.dart
    │   ├── cat/{cat_detail_screen, adoption_proposal_screen}.dart
    │   ├── favorite/favorite_screen.dart
    │   └── profile/profile_screen.dart
    └── widgets/                   # Widget reusable (button, text field, card, dll.)
```

Setiap layer memiliki tanggung jawab terpisah (**Separation of Concerns**):
- **Model** hanya berisi struktur data murni.
- **Service** hanya bertugas berkomunikasi dengan REST API / Local Storage.
- **Controller** (`ChangeNotifier`) mengelola state dan logika bisnis, menjembatani Service ↔ View.
- **View** hanya bertanggung jawab menampilkan UI dan memanggil Controller.

## ⚙️ State Management — Provider

Menggunakan package **`provider`** dengan pola `ChangeNotifier`:
- `AuthController` — status login, data user, proses login/signup/logout.
- `CatController` — daftar kucing dari API (loading/success/error state), pencarian.
- `FavoriteController` — daftar kucing favorit pengguna.

Ketiganya didaftarkan lewat `MultiProvider` di `main.dart` dan diakses di View menggunakan
`context.watch<T>()` / `context.read<T>()`.

## 🌐 Integrasi REST API

Menggunakan **[TheCatAPI](https://thecatapi.com/)** — API publik gratis:

```
GET https://api.thecatapi.com/v1/images/search?limit=20&has_breeds=1&order=RAND
```

Response berupa list data kucing (gambar + info breed) yang dipetakan ke `CatModel` dan
ditampilkan dalam bentuk grid pada Home Screen. Terdapat penanganan **loading, error, dan
retry state**.

> Aplikasi menggunakan `DEMO-API-KEY` bawaan TheCatAPI agar bisa langsung dijalankan tanpa
> registrasi. Untuk rate-limit lebih tinggi, daftar API key gratis di [thecatapi.com/signup](https://thecatapi.com/signup)
> lalu ganti nilai `apiKey` di `lib/core/app_constants.dart`.

## 💾 Local Storage

Menggunakan **`shared_preferences`** untuk menyimpan:
- Status login (`is_logged_in`)
- Token autentikasi dummy (`auth_token`)
- Data user (`user_name`, `user_email`)
- Daftar ID kucing favorit (`favorite_cat_ids`)

Saat aplikasi dibuka kembali, `SplashScreen` mengecek sesi tersimpan melalui
`AuthController.checkSession()` dan langsung mengarahkan pengguna ke Home tanpa perlu login ulang.

## 📷 Fitur Perangkat — Camera

Diimplementasikan menggunakan package **`image_picker`** pada halaman **Ajukan Adopsi**
(`adoption_proposal_screen.dart`). Pengguna wajib mengambil foto langsung dari kamera perangkat
sebagai lampiran verifikasi sebelum pengajuan adopsi dapat dikirim.

## 🚀 Cara Menjalankan Project

Karena repository ini hanya berisi source code Dart (folder `lib/`) tanpa scaffolding native
Android/iOS, ikuti langkah berikut:

```bash
# 1. Buat project Flutter baru sebagai wadah (untuk generate folder android/ios)
flutter create adopaku_app
cd adopaku_app

# 2. Hapus lib/ dan pubspec.yaml bawaan, lalu salin isi repository ini menimpanya
rm -rf lib pubspec.yaml
cp -r /path/ke/repo-ini/lib .
cp /path/ke/repo-ini/pubspec.yaml .
cp /path/ke/repo-ini/analysis_options.yaml .

# 3. Tambahkan izin Camera & Internet di android/app/src/main/AndroidManifest.xml
#    (lihat contoh di bawah)

# 4. Install dependencies
flutter pub get

# 5. Jalankan aplikasi
flutter run
```

### Tambahan izin di `android/app/src/main/AndroidManifest.xml`

Tambahkan baris berikut **di dalam tag `<manifest>`**, sebelum tag `<application>`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.CAMERA"/>
<uses-feature android:name="android.hardware.camera" android:required="false"/>
```

`minSdkVersion` disarankan minimal **21** (atur di `android/app/build.gradle` jika perlu).

## 📦 Dependencies

| Package | Kegunaan |
|---|---|
| `provider` | State management |
| `http` | Integrasi REST API |
| `shared_preferences` | Local storage |
| `image_picker` | Fitur kamera |

## 📱 Screenshot Aplikasi

> *(Lengkapi bagian ini dengan screenshot hasil `flutter run` di perangkat/emulator sebelum
> dikumpulkan — Login, Home, Detail Kucing, Ajukan Adopsi/Kamera, Favorit, Profil.)*

| Login | Home | Detail Kucing |
|---|---|---|
| _screenshot_ | _screenshot_ | _screenshot_ |

| Ajukan Adopsi (Camera) | Favorit | Profil |
|---|---|---|
| _screenshot_ | _screenshot_ | _screenshot_ |

## 👤 Identitas Mahasiswa

- Nama: Pebry Zauhary
- NIM: 24120500012
- Mata Kuliah: Mobile Computing — UAS
