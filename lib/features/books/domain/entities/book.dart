/// Entité métier pure (hors framework).
enum BookStatus { read, reading, toRead }

class Book {
  final String id;
  final String title;
  final String author;
  final int year;
  final BookStatus status;
  final String category;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.year,
    required this.status,
    required this.category,
  });
}
