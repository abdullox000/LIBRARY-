import 'package:flutter/material.dart';
import 'package:libroly/models/book_model.dart';
import 'package:libroly/view/screens/reader_screen.dart';

class BookDetailScreen extends StatelessWidget {
  final Book book;

  const BookDetailScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title), backgroundColor: Colors.blue),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: book.coverUrl != null && book.coverUrl!.isNotEmpty
                    ? Image.network(book.coverUrl!, height: 200)
                    : Container(
                        height: 200,
                        width: 150,
                        color: Colors.grey,
                        child: const Icon(Icons.book, size: 50),
                      ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              book.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Author: ${book.author}',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            const Text(
              'Book Content',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              '''Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
Donec ut erat ut augue commodo rutrum. Maecenas nec sem nec velit suscipit efficitur. 
Fusce et ultricies justo. Integer ac dui vel sapien fermentum tristique. 
Nulla facilisi. Aenean id purus a nisi sodales commodo at vel magna.''',
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
            TextButton(
              onPressed: () async {
                final txtUrl = book.textUrl;
                if (txtUrl != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ReaderScreen(title: book.title, txtUrl: txtUrl),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Bu kitobda matn yo‘q")),
                  );
                }
              },
              child: Text("Read"),
            ),
          ],
        ),
      ),
    );
  }
}
