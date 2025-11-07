import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/library_provider.dart';
import '../widgets/item_card.dart';
import 'detail_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<LibraryProvider>(context, listen: false).init();
    });
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<LibraryProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Library / Movies'), actions: [
        IconButton(
          icon: const Icon(Icons.favorite),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FavoritesScreen())),
        )
      ]),
      body: prov.loading ? const Center(child: CircularProgressIndicator()) :
        tab == 0 ? ListView.builder(
          itemCount: prov.books.length,
          itemBuilder: (_, i) {
            final b = prov.books[i];
            return ItemCard(
              title: b.title,
              subtitle: b.author,
              imageUrl: b.imageUrl,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(item: b.toJson(), isBook: true))),
              trailing: IconButton(
                icon: Icon(prov.isFavorite(b.id) ? Icons.favorite : Icons.favorite_border, color: Colors.red),
                onPressed: () => prov.toggleFavorite(b.toJson()),
              ),
            );
          },
        ) : ListView.builder(
          itemCount: prov.movies.length,
          itemBuilder: (_, i) {
            final m = prov.movies[i];
            return ItemCard(
              title: m.title,
              subtitle: m.director,
              imageUrl: m.imageUrl,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(item: m.toJson(), isBook: false))),
              trailing: IconButton(
                icon: Icon(prov.isFavorite(m.id) ? Icons.favorite : Icons.favorite_border, color: Colors.red),
                onPressed: () => prov.toggleFavorite(m.toJson()),
              ),
            );
          },
        ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: tab,
        onTap: (v) => setState(() => tab = v),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Books'),
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'Movies'),
        ],
      ),
    );
  }
}
