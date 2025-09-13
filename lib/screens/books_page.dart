import 'package:booklist/model/book.dart';
import 'package:flutter/material.dart';

class BooksPage extends StatelessWidget {
  final List<Map<String, dynamic>> dummyBook = [
    {
      "title": "Sefiller",
      "description": "Victor Hugo'nun unutulmaz klasiği",
      "imageUrl": "https://picsum.photos/200/300?1",
    },
    {
      "title": "Suç ve Ceza",
      "description": "Dostoyevski'nin insan psikolojisini işlediği başyapıt.",
      "imageUrl": "https://picsum.photos/200/300?2",
    },
    {
      "title": "Kürk Mantolu Madonna",
      "description": "Sabahattin Ali’nin aşk ve yalnızlık üzerine romanı.",
      "imageUrl": "https://picsum.photos/200/300?3",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final books = dummyBook.map((e) => Book.fromJson(e)).toList();
    print("Başarılı ✅");
    return Scaffold(
      appBar: AppBar(title: const Text("Kitap Listesi")),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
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
    );
  }
}
