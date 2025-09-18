import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'core/services/hive_services.dart';
import 'core/services/theme_service.dart';
import 'features/books/presentation/providers/book_provider.dart';

/// Point d'entrée de l'application.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.init(); // Initialise Hive + enregistre les adaptateurs.
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BookProvider()),
        ChangeNotifierProvider(create: (_) => ThemeNotifier()),
      ],
      child: const MyLibraryApp(),
    ),
  );;
}


