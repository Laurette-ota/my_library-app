import 'package:hive/hive.dart';
import '../../domain/entities/book.dart';

part 'book_model.g.dart'; // généré par build_runner

@HiveType(typeId: 0)
class BookModel {
  @HiveField(0) final String id;
  @HiveField(1) final String title;
  @HiveField(2) final String author;
  @HiveField(3) final int year;
  @HiveField(4) final String status; // enum stocké en String
  @HiveField(5) final String category;

  BookModel({
    required this.id,
    required this.title,
    required this.author,
    required this.year,
    required this.status,
    required this.category, // Ajouté et rendu obligatoire
  });

  /// Conversion vers l’entité métier.
  Book toEntity() => Book(
    id: id,
    title: title,
    author: author,
    year: year,
    status: BookStatus.values.firstWhere((e) => e.name == status),
    category: category, // Ajouté
  );

  /// Conversion depuis l’entité métier.
  factory BookModel.fromEntity(Book book) => BookModel(
    id: book.id,
    title: book.title,
    author: book.author,
    year: book.year,
    status: book.status.name,
    category: book.category,
  );
}
