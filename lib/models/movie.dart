class Movie {
  final String id;
  final String title;
  final String director;
  final String? imageUrl;

  Movie({required this.id, required this.title, required this.director, this.imageUrl});

  factory Movie.fromJson(Map<String, dynamic> j) => Movie(
    id: j['id']?.toString() ?? '',
    title: j['title'] ?? '',
    director: j['director'] ?? '',
    imageUrl: j['imageUrl'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'director': director,
    'imageUrl': imageUrl,
  };
}
