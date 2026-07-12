/// Model data kucing, dipetakan dari response TheCatAPI
/// dan dilengkapi atribut tambahan seputar adopsi (age, gender)
/// yang di-generate secara deterministik dari id kucing
/// (karena API publik tidak menyediakan data adopsi sungguhan).
class CatModel {
  final String id;
  final String imageUrl;
  final String name;
  final String breed;
  final String origin;
  final String temperament;
  final String description;
  final String lifeSpan;
  final int adaptability;
  final String age;
  final String gender;

  CatModel({
    required this.id,
    required this.imageUrl,
    required this.name,
    required this.breed,
    required this.origin,
    required this.temperament,
    required this.description,
    required this.lifeSpan,
    required this.adaptability,
    required this.age,
    required this.gender,
  });

  factory CatModel.fromJson(Map<String, dynamic> json) {
    final breeds = json['breeds'] as List<dynamic>?;
    final breedData = (breeds != null && breeds.isNotEmpty)
        ? breeds[0] as Map<String, dynamic>
        : <String, dynamic>{};

    final String id = json['id']?.toString() ?? '';
    final String breedName = breedData['name']?.toString() ?? 'Kucing Domestik';

    // Generate atribut adopsi semu yang konsisten (deterministik) dari id
    final int seed = id.codeUnits.fold(0, (a, b) => a + b);
    final List<String> genders = ['Jantan', 'Betina'];
    final List<String> ageOptions = [
      '3 bulan',
      '6 bulan',
      '1 tahun',
      '2 tahun',
      '3 tahun'
    ];

    return CatModel(
      id: id,
      imageUrl: json['url']?.toString() ?? '',
      name: breedName,
      breed: breedName,
      origin: breedData['origin']?.toString() ?? '-',
      temperament: breedData['temperament']?.toString() ?? '-',
      description: breedData['description']?.toString() ??
          'Kucing lucu dan ramah yang siap menemani hari-harimu.',
      lifeSpan: breedData['life_span']?.toString() ?? '-',
      adaptability: (breedData['adaptability'] is int)
          ? breedData['adaptability'] as int
          : 3,
      age: ageOptions[seed % ageOptions.length],
      gender: genders[seed % genders.length],
    );
  }
}
