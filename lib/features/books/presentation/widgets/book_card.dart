import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/book.dart';

/// Carte individuelle d’un livre avec statut coloré.
class BookCard extends StatelessWidget {
  final Book book;
  const BookCard({super.key, required this.book});

  Color _statusColor(BookStatus status) {
    switch (status) {
      case BookStatus.read:
        return AppColors.read;
      case BookStatus.reading:
        return AppColors.reading;
      case BookStatus.toRead:
        return AppColors.toRead;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(Icons.book, color: _statusColor(book.status)),
        title: Text(book.title,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${book.author} • ${book.year}'),
        trailing: Chip(
          label: Text(book.status.name.toUpperCase()),
          backgroundColor: _statusColor(book.status).withOpacity(0.2),
        ),
        onTap: () => Navigator.pushNamed(
          context,
          '/editBook',
          arguments: book,
        ),
      ),
    );
  }
}
