import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "https://example.com/api"; // replace with real API

  Future<List<Map<String, dynamic>>> fetchBooks() async {
    // try remote endpoint first (will fail for example.com), then fall back to local mock data
    final uri = Uri.parse('$baseUrl/books');
    try {
      final r = await http.get(uri).timeout(const Duration(seconds: 8));
      if (r.statusCode == 200) {
        final data = jsonDecode(r.body) as List;
        return data.cast<Map<String, dynamic>>();
      }
    } catch (_) {}
    // Mock / current book data
    return [
      {
        'id': 'b1',
        'title': '1984',
        'author': 'George Orwell',
        'imageUrl': 'https://picsum.photos/seed/b1/200/300'
      },
      {
        'id': 'b2',
        'title': 'The Hobbit',
        'author': 'J.R.R. Tolkien',
        'imageUrl': 'https://picsum.photos/seed/b2/200/300'
      },
      {
        'id': 'b3',
        'title': 'Clean Code',
        'author': 'Robert C. Martin',
        'imageUrl': 'https://picsum.photos/seed/b3/200/300'
      },
    ];
  }

  Future<List<Map<String, dynamic>>> fetchMovies() async {
    final uri = Uri.parse('$baseUrl/movies');
    try {
      final r = await http.get(uri).timeout(const Duration(seconds: 8));
      if (r.statusCode == 200) {
        final data = jsonDecode(r.body) as List;
        return data.cast<Map<String, dynamic>>();
      }
    } catch (_) {}
    // Mock / current movie data
    return [
      {
        'id': 'm1',
        'title': 'Inception',
        'director': 'Christopher Nolan',
        'imageUrl': 'https://picsum.photos/seed/m1/200/300'
      },
      {
        'id': 'm2',
        'title': 'The Matrix',
        'director': 'Lana & Lilly Wachowski',
        'imageUrl': 'https://picsum.photos/seed/m2/200/300'
      },
      {
        'id': 'm3',
        'title': 'The Shawshank Redemption',
        'director': 'Frank Darabont',
        'imageUrl': 'https://picsum.photos/seed/m3/200/300'
      },
    ];
  }
}
