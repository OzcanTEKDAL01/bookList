class Book {
  final String title;
  final String description;
  final String imageUrl;

  Book({
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] ?? "",
      description: json['description'] ?? "",
      imageUrl: json['imageUrl'] ?? "",
    );
  }
}
