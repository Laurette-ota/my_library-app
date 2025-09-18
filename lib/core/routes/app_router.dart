import 'package:flutter/material.dart';
import '../../../features/splash/presentation/pages/splash_page.dart';
import '../../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../../features/books/presentation/pages/book_list_page.dart';
import '../../../features/books/presentation/pages/book_form_page.dart';
import '../../../features/stats/presentation/pages/stats_page.dart';
import '../../../features/challenges/presentation/pages/challenge_page.dart';
import '../../../features/books/domain/entities/book.dart';
import '../../../core/constants/app_routes.dart';

/// Génère les routes de l’application.
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());
      case AppRoutes.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingPage());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const BookListPage());
      case AppRoutes.addBook:
        return MaterialPageRoute(builder: (_) => const BookFormPage());
      case AppRoutes.editBook:
        final book = settings.arguments as Book;
        return MaterialPageRoute(builder: (_) => BookFormPage(book: book));
      case AppRoutes.stats:
        return MaterialPageRoute(builder: (_) => const StatsPage());
      case AppRoutes.challenges:
        return MaterialPageRoute(builder: (_) => const ChallengePage());
      default:
        return MaterialPageRoute(builder: (_) => const SplashPage());
    }
  }
}
