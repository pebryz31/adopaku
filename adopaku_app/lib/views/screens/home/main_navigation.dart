import 'package:flutter/material.dart';
import '../../widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import '../favorite/favorite_screen.dart';
import '../profile/profile_screen.dart';
import 'chat_placeholder_screen.dart';

/// Wadah utama pasca-login yang menampung Home, Chat, Favorit, dan Profil
/// dengan bottom navigation bar, sesuai desain "Navigation Bar" pada UTS.
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _index = 0;

  final _screens = const [
    HomeScreen(),
    ChatPlaceholderScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}
