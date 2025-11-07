import 'package:flutter/foundation.dart';
import '../models/book.dart';
import '../models/movie.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class LibraryProvider extends ChangeNotifier {
  final ApiService api = ApiService();

  List<Book> books = [];
  List<Movie> movies = [];
  List<Map<String, dynamic>> favorites = [];
  bool loading = false;

  Future<void> init() async {
    await StorageService.init();
    favorites = StorageService.getFavorites();
    await loadAll();
  }

  Future<void> loadAll() async {
    loading = true; notifyListeners();
    final b = await api.fetchBooks();
    final m = await api.fetchMovies();
    books = b.map((e) => Book.fromJson(e)).toList();
    movies = m.map((e) => Movie.fromJson(e)).toList();
    loading = false; notifyListeners();
  }

  bool isFavorite(String id) => favorites.any((f) => f['id'] == id);

  Future<void> toggleFavorite(Map<String, dynamic> item) async {
    final id = item['id'];
    if (isFavorite(id)) {
      favorites.removeWhere((f) => f['id'] == id);
    } else {
      favorites.add(item);
    }
    await StorageService.saveFavorites(favorites);
    notifyListeners();
  }
}
