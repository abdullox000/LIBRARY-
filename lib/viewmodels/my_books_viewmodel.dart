import 'package:flutter/material.dart';
import 'package:libroly/models/book_model.dart';

class MyBooksViewModel extends ChangeNotifier {
  final List<Book> _myBooks = [];

  List<Book> get myBooks => List.unmodifiable(_myBooks);

  void addBook(Book book) {
    if (!_myBooks.any((b) => b.id == book.id)) {
      _myBooks.add(book);
      notifyListeners();
    }
  }

  void removeBook(Book book) {
    _myBooks.removeWhere((b) => b.id == book.id);
    notifyListeners();
  }

  bool isInMyBooks(Book book) {
    return _myBooks.any((b) => b.id == book.id);
  }

  void clearBooks() {
    _myBooks.clear();
    notifyListeners();
  }
}
