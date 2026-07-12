import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../controllers/auth_controller.dart';
import '../../../controllers/cat_controller.dart';
import '../../../controllers/favorite_controller.dart';
import '../../../core/app_colors.dart';
import '../../widgets/cat_card.dart';
import '../cat/cat_detail_screen.dart';

/// Home Screen — mengambil dan menampilkan daftar kucing dari REST API
/// (TheCatAPI) melalui CatController (Provider), sesuai desain "Home screen".
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CatController>().loadCats();
      context.read<FavoriteController>().loadFavorites();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final catController = context.watch<CatController>();
    final userName = auth.currentUser?.name ?? 'Sahabat Kucing';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => context.read<CatController>().refresh(),
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Halo, $userName!',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.darkGreen,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                const Text(
                                  'Temukan sahabat barumu hari ini',
                                  style: TextStyle(color: AppColors.textMuted),
                                ),
                              ],
                            ),
                          ),
                          const CircleAvatar(
                            radius: 22,
                            backgroundColor: AppColors.primary,
                            child: Icon(Icons.pets, color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              onChanged: (v) =>
                                  context.read<CatController>().setSearchQuery(v),
                              decoration: InputDecoration(
                                hintText: 'Cari nama atau sifat kucing...',
                                hintStyle:
                                    const TextStyle(color: AppColors.textMuted),
                                prefixIcon: const Icon(Icons.search,
                                    color: AppColors.textMuted),
                                filled: true,
                                fillColor: AppColors.card,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  borderSide: BorderSide.none,
                                ),
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 0),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            height: 48,
                            width: 48,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(Icons.tune, color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              _buildBody(catController),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(CatController controller) {
    if (controller.status == CatLoadStatus.loading) {
      return const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator(color: AppColors.primary)),
      );
    }

    if (controller.status == CatLoadStatus.error) {
      return SliverFillRemaining(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.wifi_off, size: 48, color: AppColors.textMuted),
                const SizedBox(height: 12),
                Text(
                  'Gagal memuat data: ${controller.errorMessage}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.textMuted),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => controller.loadCats(),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white),
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final cats = controller.filteredCats;

    if (cats.isEmpty) {
      return const SliverFillRemaining(
        child: Center(
          child: Text('Tidak ada kucing ditemukan',
              style: TextStyle(color: AppColors.textMuted)),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 0.72,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final cat = cats[index];
            return CatCard(
              cat: cat,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => CatDetailScreen(catId: cat.id)),
              ),
            );
          },
          childCount: cats.length,
        ),
      ),
    );
  }
}
