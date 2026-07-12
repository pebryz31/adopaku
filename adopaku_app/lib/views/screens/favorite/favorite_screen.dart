import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../controllers/cat_controller.dart';
import '../../../controllers/favorite_controller.dart';
import '../../../core/app_colors.dart';
import '../../widgets/cat_card.dart';
import '../cat/cat_detail_screen.dart';

/// Favorite Screen — menampilkan kucing yang disimpan pengguna,
/// berdasarkan data id favorit yang tersimpan pada Local Storage.
class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteController = context.watch<FavoriteController>();
    final catController = context.watch<CatController>();

    final favoriteCats = catController.cats
        .where((cat) => favoriteController.isFavorite(cat.id))
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Favorit',
            style: TextStyle(color: AppColors.darkGreen, fontWeight: FontWeight.w800)),
      ),
      body: favoriteCats.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 64, color: AppColors.textMuted),
                  SizedBox(height: 12),
                  Text('Belum ada kucing favorit',
                      style: TextStyle(color: AppColors.textMuted)),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.72,
              ),
              itemCount: favoriteCats.length,
              itemBuilder: (context, index) {
                final cat = favoriteCats[index];
                return CatCard(
                  cat: cat,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => CatDetailScreen(catId: cat.id)),
                  ),
                );
              },
            ),
    );
  }
}
