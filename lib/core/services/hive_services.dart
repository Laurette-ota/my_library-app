import 'package:hive_flutter/hive_flutter.dart';
import '../../features/books/data/models/book_model.dart';

/// Initialisation Hive + ouverture des box.
class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();
    // Enregistre l’adaptateur généré pour BookModel.
    Hive.registerAdapter(BookModelAdapter());
    // Box pour les livres.
    await Hive.openBox<BookModel>('books');
    // Box pour les badges / stats.
    await Hive.openBox<String>('badges');

    await Hive.openBox<String>('categories');

  }

  // Accès rapides
  static Box<BookModel> get booksBox => Hive.box<BookModel>('books');
  static Box<String>   get badgesBox => Hive.box<String>('badges');
}
