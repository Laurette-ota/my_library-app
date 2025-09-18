import 'package:flutter/material.dart';
import '../../domain/entities/book.dart';

class StatusSwitcher extends StatelessWidget {
  final BookStatus currentStatus;
  final ValueChanged<BookStatus> onChanged;

  const StatusSwitcher({
    required this.currentStatus,
    required this.onChanged,
    super.key,
  });

  // Icône selon le statut
  IconData _icon(BookStatus status) {
    switch (status) {
      case BookStatus.read:
        return Icons.check_circle;
      case BookStatus.reading:
        return Icons.schedule;
      case BookStatus.toRead:
        return Icons.bookmark_border;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (child, animation) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.2, 0),
            end: Offset.zero,
          ).animate(animation),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      child: DropdownButton<BookStatus>(
        key: ValueKey(currentStatus), // Clé obligatoire pour l'animation
        value: currentStatus,
        underline: const SizedBox(),
        icon: Icon(_icon(currentStatus), color: Theme.of(context).primaryColor),
        items: BookStatus.values.map((status) {
          return DropdownMenuItem<BookStatus>(
            value: status,
            child: Text(status.name.toUpperCase()),
          );
        }).toList(),
        onChanged: (val) => onChanged(val!),
      ),
    );
  }
}