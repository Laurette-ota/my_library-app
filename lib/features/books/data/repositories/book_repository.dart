import '../../../../core/services/hive_services.dart';
import '../models/book_model.dart';
import '../../domain/entities/book.dart';

/// Couche d’accès aux données (Hive).
class BookRepository {
  Future<void> save(Book book) async =>
      HiveService.booksBox.put(book.id, BookModel.fromEntity(book));

  Future<void> delete(String id) async => HiveService.booksBox.delete(id);

  List<Book> fetchAll() =>
      HiveService.booksBox.values.map((m) => m.toEntity()).toList();
}
