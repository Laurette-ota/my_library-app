import 'package:flutter/material.dart';
import '../core/utils/glassBox.dart';

class NavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const NavBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      child: BottomNavigationBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        currentIndex: currentIndex,
        onTap: onTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search_off_outlined), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.history_rounded), label: 'hystorique'),
          BottomNavigationBarItem(icon: Icon(Icons.badge_outlined), label: 'Badges'),
          BottomNavigationBarItem(icon: Icon(Icons.query_stats_outlined), label: 'hystorique'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Paramètres'),



        ],
      ),
    );
  }
}