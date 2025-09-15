import 'package:booklist/model/book.dart';
import 'package:flutter/material.dart';

class BooksPage extends StatefulWidget {
  @override
  State<BooksPage> createState() => _BooksPageState();
}

class _BooksPageState extends State<BooksPage> {
  List<Book> allBooks = [
    Book(
      title: "Sefiller",
      description: "Victor Hugo'nun ünlü eseri.",
      imageUrl: "https://picsum.photos/200/300",
    ),
    Book(
      title: "Suç ve Ceza",
      description: "Dostoyevski'den bir klasik.",
      imageUrl: "https://picsum.photos/200/301",
    ),
    Book(
      title: "Kürk Mantolu Madonna",
      description: "Sabahattin Ali'nin unutulmaz romanı.",
      imageUrl: "https://picsum.photos/200/302",
    ),
  ];

  List<Book> filteredBooks = [];

  @override
  void initState() {
    super.initState();
    filteredBooks = allBooks;
  }

  void searchBook(String query) {
    final suggestions = allBooks.where((book) {
      final titleLower = book.title.toLowerCase();
      final searchLower = query.toLowerCase();
      return titleLower.contains(searchLower);
    }).toList();

    setState(() {
      filteredBooks = suggestions;
    });
  }

  @override
  Widget build(BuildContext context) {
    print("Başarılı ✅");
    return Scaffold(
      appBar: AppBar(title: const Text("Kitap Listesi")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: searchBook,
              decoration: InputDecoration(
                hintText: "Kitap ara...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredBooks.length,
              itemBuilder: (context, index) {
                final book = filteredBooks[index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    leading: Image.network(
                      book.imageUrl,
                      width: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(book.title),
                    subtitle: Text(book.description),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
