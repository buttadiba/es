import 'package:flutter/material.dart';
import 'package:ii/details.dart';

void main() => runApp(const LibraryApp());

class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CatalogPage(),
    );
  }
}

// Modèle Book
class Book {
  final String title;
  final String author;
  final String imageUrl;

  Book({
    required this.title,
    required this.author,
    required this.imageUrl,
  });
}

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  final List<Book> _allBooks = [
    Book(
      title: "L'Étranger",
      author: "Albert Camus",
      imageUrl:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3m972e8FEvBi7ETC03avlJcZDg8nT9dWLSw&s",
    ),
    Book(
      title: "1984",
      author: "George Orwell",
      imageUrl: "https://picsum.photos/200/300?1",
    ),
    Book(
      title: "Le Petit Prince",
      author: "Antoine de Saint-Exupéry",
      imageUrl: "https://picsum.photos/200/300?2",
    ),
    Book(
      title: "L'Alchimiste",
      author: "Paulo Coelho",
      imageUrl: "https://picsum.photos/200/300?3",
    ),
    Book(
      title: "Dune",
      author: "Frank Herbert",
      imageUrl: "https://picsum.photos/200/300?4",
    ),
    Book(
      title: "Fondation",
      author: "Isaac Asimov",
      imageUrl: "https://picsum.photos/200/300?5",
    ),
  ];

  List<Book> _foundBooks = [];

  @override
  void initState() {
    super.initState();
    _foundBooks = _allBooks;
  }

  void _runFilter(String keyword) {
    setState(() {
      _foundBooks = _allBooks
          .where((book) =>
              book.title.toLowerCase().contains(keyword.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 6, 8, 62),

      appBar: AppBar(
        title: const Text("Catalogue de livres"),
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 6, 8, 62),

        ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              onChanged: _runFilter,
              decoration: const InputDecoration(
                hintText: "Rechercher un livre...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: _foundBooks.length,
                itemBuilder: (context, index) {
                  final book = _foundBooks[index];

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      leading: Image.network(
                        book.imageUrl,
                        width: 100,
                        height: 200,
                        fit: BoxFit.cover,
                        
                      ),
                      title: Text(
                        book.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(book.author),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => BookDetailPage(book: book)),
                        );

                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
