import 'package:flutter/material.dart';
import 'core/constants/app_routes.dart';
import 'core/services/theme_service.dart';
import 'core/routes/app_router.dart';
import 'features/books/presentation/pages/book_list_page.dart';
import 'features/challenges/presentation/pages/challenge_page.dart';
import 'features/nav_bar.dart';
import 'features/stats/presentation/pages/stats_page.dart';

/// Widget racine avec gestion du thème sombre/clair.
class MyLibraryApp extends StatefulWidget {
  const MyLibraryApp({super.key});

  @override
  State<MyLibraryApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyLibraryApp> {
  bool _isDark = false;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // Chargement du thème sauvegardé.
    ThemeService.loadTheme().then((val) => setState(() => _isDark = val));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyLibrary',
      theme: _isDark ? ThemeData.dark() : ThemeData.light(),
      home: _buildHomeWithNavBar(),
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }

  Widget _buildHomeWithNavBar() {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          BookListPage(),
          Placeholder(), // Remplacez par vos autres pages
          StatsPage(),
          ChallengePage(),
        ],
      ),
      bottomNavigationBar: NavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
