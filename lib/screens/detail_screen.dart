import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/library_provider.dart';

class DetailScreen extends StatelessWidget {
  final Map<String, dynamic> item;
  final bool isBook;
  const DetailScreen({super.key, required this.item, required this.isBook});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<LibraryProvider>(context);
    final title = item['title'] ?? '';
    final subtitle = isBook ? (item['author'] ?? '') : (item['director'] ?? '');
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: [
        IconButton(
          icon: Icon(prov.isFavorite(item['id']) ? Icons.favorite : Icons.favorite_border, color: Colors.red),
          onPressed: () => prov.toggleFavorite(item),
        )
      ]),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (item['imageUrl'] != null) Image.network(item['imageUrl']),
          const SizedBox(height: 12),
          Text(title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(subtitle),
          const SizedBox(height: 16),
          Text(item.toString()),
        ]),
      ),
    );
  }
}
