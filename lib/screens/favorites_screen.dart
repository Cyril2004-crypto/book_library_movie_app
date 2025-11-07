import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/library_provider.dart';
import '../widgets/item_card.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<LibraryProvider>(context);
    final items = prov.favorites;
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: items.isEmpty
          ? const Center(child: Text('No favorites yet'))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) {
                final it = items[i];
                return ItemCard(
                  title: it['title'] ?? '',
                  subtitle: it['author'] ?? it['director'] ?? '',
                  imageUrl: it['imageUrl'],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(
                        item: it,
                        isBook: it.containsKey('author'),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}