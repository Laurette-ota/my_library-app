import 'package:hive/hive.dart';
import '../../features/books/data/models/book_model.dart';
import '../../features/books/domain/entities/book.dart';

/// Service léger pour les statistiques.
class StatsService {
  static int getBooksByStatus(BookStatus status) =>
      Hive.box<BookModel>('books')
          .values
          .where((m) => m.status == status.name)
          .length;
}
