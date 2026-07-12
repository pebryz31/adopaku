import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../controllers/cat_controller.dart';
import '../../../controllers/favorite_controller.dart';
import '../../../core/app_colors.dart';
import '../../widgets/primary_button.dart';
import 'adoption_proposal_screen.dart';

/// Cat Detail Screen — mengikuti desain "Cat Profile" pada UTS.
/// Data diambil dari CatController yang sudah memuat hasil REST API.
class CatDetailScreen extends StatelessWidget {
  final String catId;

  const CatDetailScreen({super.key, required this.catId});

  @override
  Widget build(BuildContext context) {
    final cat = context.watch<CatController>().findById(catId);
    final favoriteController = context.watch<FavoriteController>();

    if (cat == null) {
      return const Scaffold(
        body: Center(child: Text('Data kucing tidak ditemukan')),
      );
    }

    final isFav = favoriteController.isFavorite(cat.id);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor: AppColors.background,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: Colors.white.withValues(alpha: 0.9),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: CircleAvatar(
                  backgroundColor: Colors.white.withValues(alpha: 0.9),
                  child: IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: AppColors.favorite,
                    ),
                    onPressed: () => favoriteController.toggleFavorite(cat.id),
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                cat.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: AppColors.border,
                  child: const Icon(Icons.pets, size: 64, color: AppColors.textMuted),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cat.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppColors.darkGreen,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(cat.breed,
                      style: const TextStyle(color: AppColors.textMuted)),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      _InfoChip(icon: Icons.cake_outlined, label: cat.age),
                      const SizedBox(width: 10),
                      _InfoChip(
                        icon: cat.gender == 'Jantan' ? Icons.male : Icons.female,
                        label: cat.gender,
                      ),
                      const SizedBox(width: 10),
                      _InfoChip(icon: Icons.public, label: cat.origin),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'Tentang',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    cat.description,
                    style: const TextStyle(
                        color: AppColors.textMuted, height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Sifat',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: cat.temperament
                        .split(',')
                        .map((t) => Chip(
                              label: Text(t.trim()),
                              backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                              labelStyle: const TextStyle(color: AppColors.primaryDark),
                              side: BorderSide.none,
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 28),
                  PrimaryButton(
                    label: 'Ajukan Adopsi',
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => AdoptionProposalScreen(cat: cat),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(width: 6),
          Text(label,
              style: const TextStyle(fontSize: 12, color: AppColors.textDark)),
        ],
      ),
    );
  }
}
