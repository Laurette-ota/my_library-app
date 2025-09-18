import 'package:flutter/material.dart';
import '../../data/repositories/book_repository.dart';
import '../../domain/usecases/book_usecase.dart';
import '../../domain/entities/book.dart';

/// Provider ChangeNotifier pour l’UI.
class BookProvider extends ChangeNotifier {
  final BookUseCase _useCase = BookUseCase(BookRepository());

  List<Book> _books = [];
  List<Book> get books => _books;

  BookProvider() {
    _loadBooks();
  }

  void _loadBooks() {
    _books = _useCase.getAllBooks();
    notifyListeners();
  }

  void addBook(Book book) {
    _useCase.addBook(book);
    _loadBooks();
  }

  void updateBook(Book book) {
    _useCase.updateBook(book);
    _loadBooks();
  }

  void deleteBook(String id) {
    _useCase.deleteBook(id);
    _loadBooks();
  }
}
