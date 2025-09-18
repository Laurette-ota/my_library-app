import '../../data/repositories/book_repository.dart';
import '../entities/book.dart';

/// Logique métier (Clean Architecture).
class BookUseCase {
  final BookRepository _repo;
  BookUseCase(this._repo);

  Future<void> addBook(Book book)   => _repo.save(book);
  Future<void> updateBook(Book book)=> _repo.save(book);
  Future<void> deleteBook(String id)=> _repo.delete(id);
  List<Book> getAllBooks()          => _repo.fetchAll();
}
