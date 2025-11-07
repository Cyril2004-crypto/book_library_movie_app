class Book {
  final String id;
  final String title;
  final String author;
  final String? imageUrl;

  Book({required this.id, required this.title, required this.author, this.imageUrl});

  factory Book.fromJson(Map<String, dynamic> j) => Book(
    id: j['id']?.toString() ?? '',
    title: j['title'] ?? '',
    author: j['author'] ?? '',
    imageUrl: j['imageUrl'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'author': author,
    'imageUrl': imageUrl,
  };
}
