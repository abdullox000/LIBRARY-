import 'package:flutter/material.dart';
import 'package:libroly/core/widgets/book_section.dart';
import 'package:libroly/viewmodels/book_viewmodel.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<BookViewModel>(context, listen: false).fetchBooks());
  }

  @override
  Widget build(BuildContext context) {
    final bookViewModel = Provider.of<BookViewModel>(context);

    if (bookViewModel.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (bookViewModel.error != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Library", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Text(
            'Xatolik: ${bookViewModel.error}',
            style: const TextStyle(color: Colors.red),
          ),
        ),
      );
    }

    final books = bookViewModel.books;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Library", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  onChanged: (value) {
                    bookViewModel.filterBooks(value);
                  },
                  decoration: InputDecoration(
                    hintText: "Search books...",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                BookSection(
                  title: "Top Books",
                  books: books,
                  showAddButton: true,
                ),
                BookSection(
                  title: "Recently Released",
                  books: books.reversed.toList(),
                  showAddButton: true,
                ),
                BookSection(
                  title: "Recently Read",
                  books: books.take(3).toList(),
                  showAddButton: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}