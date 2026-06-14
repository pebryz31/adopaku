import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../widgets/adopaku_logo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  int _currentCatIndex = 0;
  bool _isBookmarked = false;

  final List<Map<String, dynamic>> _cats = [
    {
      'name': 'Molgi',
      'age': '1 Tahun 1 Bulan',
      'location': 'Jakarta (2,5 km)',
      'desc':
          'Molgi merupakan kucing yang kami rawat selama 1 tahun. Molgi menyukai ikan air tawar dan tidak terlalu menyukai makanan kering. Kucing satu ini sangat manja.',
      'sex': 'Jantan',
      'breed': 'Persian',
      'weight': '2kg',
      'character': ['Bulu lebat', 'Manja', 'Suka main', 'Manja'],
      'appearance': ['Bulu lebat', 'Manja', 'Suka main', 'Suka main'],
      'hobby': 'Bermain Bola, Lari, Bersembunyi',
      'postedBy': 'Sarah Hermanto',
      'postedAgo': '2 bulan lalu',
      'color': const Color(0xFFE8A87C),
    },
    {
      'name': 'Mochi',
      'age': '8 Bulan',
      'location': 'Bandung (5 km)',
      'desc':
          'Mochi adalah kucing putih berbulu panjang yang sangat jinak. Dia suka bermain dengan bola benang dan tidur di bawah sinar matahari.',
      'sex': 'Betina',
      'breed': 'Anggora',
      'weight': '1,5kg',
      'character': ['Jinak', 'Manja', 'Pendiam', 'Bersih'],
      'appearance': ['Bulu putih', 'Panjang', 'Lembut', 'Bersih'],
      'hobby': 'Tidur, Bermain Benang, Berjemur',
      'postedBy': 'Andi Pratama',
      'postedAgo': '1 minggu lalu',
      'color': const Color(0xFFB0C4B1),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final cat = _cats[_currentCatIndex];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Cat image header
                  _CatImageHeader(
                    catColor: cat['color'] as Color,
                    catName: cat['name'] as String,
                    totalCats: _cats.length,
                    currentIndex: _currentCatIndex,
                    isBookmarked: _isBookmarked,
                    onPrev: () {
                      if (_currentCatIndex > 0) {
                        setState(() {
                          _currentCatIndex--;
                          _isBookmarked = false;
                        });
                      }
                    },
                    onNext: () {
                      if (_currentCatIndex < _cats.length - 1) {
                        setState(() {
                          _currentCatIndex++;
                          _isBookmarked = false;
                        });
                      }
                    },
                    onBookmark: () {
                      setState(() => _isBookmarked = !_isBookmarked);
                    },
                  ),

                  // Cat info
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Name + bookmark
                        Row(
                          children: [
                            Text(
                              cat['name'] as String,
                              style: GoogleFonts.poppins(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark,
                              ),
                            ),
                            const Spacer(),
                            Icon(
                              _isBookmarked
                                  ? Icons.bookmark
                                  : Icons.bookmark_border,
                              color: AppColors.textDark,
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),

                        // Age
                        Row(
                          children: [
                            const Icon(Icons.pets,
                                size: 14, color: AppColors.textMedium),
                            const SizedBox(width: 4),
                            Text(
                              cat['age'] as String,
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                color: AppColors.textMedium,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),

                        // Location
                        Row(
                          children: [
                            const Icon(Icons.location_on,
                                size: 14, color: AppColors.textMedium),
                            const SizedBox(width: 4),
                            Text(
                              cat['location'] as String,
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                color: AppColors.textMedium,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Description
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: (cat['desc'] as String).substring(
                                    0,
                                    (cat['desc'] as String).length > 100
                                        ? 100
                                        : (cat['desc'] as String).length),
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: AppColors.textMedium,
                                  height: 1.5,
                                ),
                              ),
                              TextSpan(
                                text: ' Baca selengkapnya >',
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Data Identitas
                        _SectionTitle(title: 'Data Identitas'),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            _InfoChip(
                                label: cat['sex'] as String, sublabel: 'Seks'),
                            const SizedBox(width: 8),
                            _InfoChip(
                                label: cat['breed'] as String,
                                sublabel: 'Ras',
                                isHighlighted: true),
                            const SizedBox(width: 8),
                            _InfoChip(
                                label: cat['weight'] as String,
                                sublabel: 'Berat',
                                isHighlighted: true),
                            const SizedBox(width: 4),
                            const Icon(Icons.chevron_right,
                                color: AppColors.textLight),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Karakter
                        _SectionTitle(title: 'Karakter'),
                        const SizedBox(height: 10),
                        _TagGrid(tags: cat['character'] as List<String>),
                        const SizedBox(height: 20),

                        // Penampilan
                        _SectionTitle(title: 'Penampilan'),
                        const SizedBox(height: 10),
                        _TagGrid(tags: cat['appearance'] as List<String>),
                        const SizedBox(height: 20),

                        // Hobi
                        _SectionTitle(title: 'Hobi'),
                        const SizedBox(height: 8),
                        Text(
                          cat['hobby'] as String,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Posted info
                        Text(
                          'Diposting sejak ${cat['postedAgo']}',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: AppColors.textMedium,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              'Diposting oleh ',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: AppColors.textMedium,
                              ),
                            ),
                            Text(
                              cat['postedBy'] as String,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 80),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // Action buttons (floating)
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Reject
            _ActionButton(
              icon: Icons.close,
              color: Colors.white,
              iconColor: Colors.red.shade400,
              onTap: () {
                if (_currentCatIndex < _cats.length - 1) {
                  setState(() => _currentCatIndex++);
                }
              },
            ),
            // Like
            _ActionButton(
              icon: Icons.favorite,
              color: AppColors.primary,
              iconColor: Colors.white,
              size: 60,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Kamu menyukai ${cat['name']}! 🐱',
                      style: GoogleFonts.poppins(),
                    ),
                    backgroundColor: AppColors.primary,
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            ),
            // Chat
            _ActionButton(
              icon: Icons.chat_bubble_outline,
              color: Colors.white,
              iconColor: AppColors.primary,
              onTap: () {},
            ),
          ],
        ),
      ),

      // Bottom navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textLight,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedLabelStyle:
            GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w500),
        unselectedLabelStyle: GoogleFonts.poppins(fontSize: 11),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.description_outlined), label: 'Proposal'),
          BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

class _CatImageHeader extends StatelessWidget {
  final Color catColor;
  final String catName;
  final int totalCats;
  final int currentIndex;
  final bool isBookmarked;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final VoidCallback onBookmark;

  const _CatImageHeader({
    required this.catColor,
    required this.catName,
    required this.totalCats,
    required this.currentIndex,
    required this.isBookmarked,
    required this.onPrev,
    required this.onNext,
    required this.onBookmark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      width: double.infinity,
      color: catColor.withOpacity(0.3),
      child: Stack(
        children: [
          // Background cat illustration
          Center(
            child: Icon(
              Icons.pets,
              size: 120,
              color: catColor.withOpacity(0.6),
            ),
          ),

          // Top navigation
          Positioned(
            top: 48,
            left: 16,
            right: 16,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_back, size: 20),
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.filter_list, size: 20),
                  ),
                ),
              ],
            ),
          ),

          // Prev / Next arrows
          Positioned(
            left: 8,
            top: 0,
            bottom: 0,
            child: Center(
              child: GestureDetector(
                onTap: onPrev,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.7),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.chevron_left),
                ),
              ),
            ),
          ),
          Positioned(
            right: 8,
            top: 0,
            bottom: 0,
            child: Center(
              child: GestureDetector(
                onTap: onNext,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.7),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.chevron_right),
                ),
              ),
            ),
          ),

          // Dots indicator
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                totalCats,
                (i) => Container(
                  width: i == currentIndex ? 20 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: i == currentIndex
                        ? Colors.white
                        : Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.textDark,
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final String sublabel;
  final bool isHighlighted;

  const _InfoChip({
    required this.label,
    required this.sublabel,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isHighlighted ? AppColors.tagBg : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
          Text(
            sublabel,
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: AppColors.textMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _TagGrid extends StatelessWidget {
  final List<String> tags;
  const _TagGrid({required this.tags});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: tags
          .map(
            (t) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.inputBorder),
              ),
              child: Text(
                t,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: AppColors.textDark,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color iconColor;
  final double size;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.color,
    required this.iconColor,
    this.size = 50,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Icon(icon, color: iconColor, size: size * 0.45),
      ),
    );
  }
}
