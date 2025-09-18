import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/services/theme_service.dart'; // <-- ton service
import '../../../../core/utils/glassBox.dart';
import '../providers/book_provider.dart';
import '../widgets/book_card.dart';

/// Liste principale des livres.
class BookListPage extends StatefulWidget {
  const BookListPage({super.key});

  @override
  State<BookListPage> createState() => _BookListPageState();
}

class _BookListPageState extends State<BookListPage> {
  final _filterCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filterCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _filterCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MyLibrary')),
      drawer: Drawer(
        child: ListView(
          children: [
            SwitchListTile(
              title: const Text('Mode sombre'),
              value: Theme.of(context).brightness == Brightness.dark,
              onChanged: (isDark) async {
                await ThemeService.saveTheme(isDark); // <-- enregistre le choix
                if (mounted) {
                  Provider.of<ThemeNotifier?>(context, listen: false)?.toggle(); // <-- met à jour le thème
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.download),
              title: const Text('Exporter JSON'),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Export – à faire')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.upload),
              title: const Text('Importer JSON'),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Import – à faire')),
                );
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          GlassBox(
            child: TextFormField(
              controller: _filterCtrl,
              decoration: const InputDecoration(
                hintText: 'Filtrer par catégorie',
                border: InputBorder.none,
              ),
            ),
          ),
          Expanded(
            child: Consumer<BookProvider>(
              builder: (_, provider, __) {
                var books = provider.books;
                final filter = _filterCtrl.text.trim().toLowerCase();
                if (filter.isNotEmpty) {
                  books = books
                      .where((b) =>
                      b.category.toLowerCase().contains(filter))
                      .toList();
                }
                if (books.isEmpty) {
                  return const Center(
                      child: Text('Aucun livre dans cette catégorie.'));
                }
                return GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: books.length,
                  itemBuilder: (_, i) => BookCard(book: books[i]),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.addBook),
        child: const Icon(Icons.add),
      ),
    );
  }
}