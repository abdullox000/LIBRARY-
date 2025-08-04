import 'package:flutter/material.dart';
import 'package:libroly/viewmodels/my_books_viewmodel.dart';
import 'package:provider/provider.dart';

class MyBooksScreen extends StatelessWidget {
  const MyBooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final myBooks = context.watch<MyBooksViewModel>().myBooks;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Book List", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: myBooks.isEmpty
          ? const Center(child: Text("No books added yet"))
          : ListView.builder(
              itemCount: myBooks.length,
              itemBuilder: (context, index) {
                final book = myBooks[index];
                return ListTile(
                  leading: book.coverUrl != null
                      ? Image.network(book.coverUrl!, width: 50, fit: BoxFit.cover)
                      : const Icon(Icons.book),
                  title: Text(book.title),
                  subtitle: Text(book.author),
                );
              },
            ),
    );
  }
}