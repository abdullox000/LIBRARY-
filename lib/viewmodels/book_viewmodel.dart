import 'package:flutter/material.dart';
import '../core/services/book_service.dart';
import '../models/book_model.dart';

class BookViewModel extends ChangeNotifier {
  List<Book> _books = [];
  List<Book> get books => _searchQuery.isEmpty ? _books : _filteredBooks;

  bool isLoading = false;
  String? error;

  String _searchQuery = '';
  List<Book> _filteredBooks = [];

  bool _hasFetched = false;

  Future<void> fetchBooks() async {
    if (_hasFetched) return;

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final fetchedBooks = await BookService.fetchGutendexBooks();
      _books = fetchedBooks;
      _filteredBooks = fetchedBooks;
      _hasFetched = true;
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void filterBooks(String query) {
    _searchQuery = query.trim().toLowerCase();
    if (_searchQuery.isEmpty) {
      _filteredBooks = _books;
    } else {
      _filteredBooks = _books.where((book) {
        final title = book.title.toLowerCase();
        final author = book.author.toLowerCase();
        return title.contains(_searchQuery) || author.contains(_searchQuery);
      }).toList();
    }
    notifyListeners();
  }
}