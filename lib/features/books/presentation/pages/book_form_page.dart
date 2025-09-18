import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/barcode_service.dart';
import '../../../../core/utils/glassBox.dart';
import '../../domain/entities/book.dart';
import '../providers/book_provider.dart';
import '../../../../core/constants/app_strings.dart';

/// Écran d’ajout ou d’édition d’un livre.
class BookFormPage extends StatefulWidget {
  final Book? book; // null = création
  const BookFormPage({super.key, this.book});

  @override
  State<BookFormPage> createState() => _BookFormPageState();
}

class _BookFormPageState extends State<BookFormPage> {
  // Ajoutez ces déclarations
  late String _category;
  final _formKey = GlobalKey<FormState>();
  late String _title;
  late String _author;
  late int _year;
  late BookStatus _status;

  @override
  void initState() {
    super.initState();
    _title = widget.book?.title ?? '';
    _author = widget.book?.author ?? '';
    _year = widget.book?.year ?? DateTime.now().year;
    _status = widget.book?.status ?? BookStatus.toRead;
    _category = widget.book?.category ?? ''; // Initialisation de la catégorie

    // Liez les contrôleurs aux valeurs initiales
    _titleCtrl.text = _title;
    _authorCtrl.text = _author;
    _yearCtrl.text = _year.toString();
    _categoryCtrl.text = _category;

  }

  final _titleCtrl  = TextEditingController();
  final _authorCtrl = TextEditingController();
  final _yearCtrl   = TextEditingController();
  final _categoryCtrl = TextEditingController();

  @override
  void dispose() {
    _titleCtrl.dispose();
    _authorCtrl.dispose();
    _yearCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final book = Book(
      id: widget.book?.id ?? const Uuid().v4(),
      title: _title,
      author: _author,
      year: _year,
      status: _status, category: '',
    );
    final provider = Provider.of<BookProvider>(context, listen: false);
    widget.book == null
        ? provider.addBook(book)
        : provider.updateBook(book);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    // Ajouts dans le build
    return Scaffold(
      backgroundColor: AppColors.lightBg,
      appBar: AppBar(
        title: const Text('Ajouter un livre'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                // Scan ISBN
                IconButton(
                  icon: const Icon(Icons.qr_code_scanner),
                  onPressed: () async {
                    final code = await BarcodeService.scanISBN();
                    if (code != null) {
                      // TODO remplir via API
                      _titleCtrl.text = code;
                    }
                  },
                ),
                const SizedBox(width: 8),
                // Photo couverture
                GestureDetector(
                  onTap: () async {
                    // TODO image_picker
                  },
                  child: Container(
                    width: 60, height: 90,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.grey[200],
                    ),
                    child: const Icon(Icons.camera_alt, color: Colors.grey),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Titre
            GlassBox(
              child: TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Titre', border: InputBorder.none),
              ),
            ),
            const SizedBox(height: 16),
            // Auteur
            GlassBox(
              child: TextFormField(
                controller: _authorCtrl,
                decoration: const InputDecoration(labelText: 'Auteur', border: InputBorder.none),
              ),
            ),
            const SizedBox(height: 16),
            // Année
            GlassBox(
              child: TextFormField(
                controller: _yearCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Année', border: InputBorder.none),
              ),
            ),
            // Categorie
            const SizedBox(height: 16),
            GlassBox(
              child: TextFormField(
                controller: _categoryCtrl,
                decoration: const InputDecoration(labelText: 'Catégorie', border: InputBorder.none),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                final newCat = _categoryCtrl.text.trim();
                if (newCat.isNotEmpty) {
                  Hive.box<String>('categories').add(newCat);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Catégorie « $newCat » ajoutée')),
                  );
                }
              },
              child: const Text('+ Nouvelle catégorie'),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _save,
              child: const Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}

