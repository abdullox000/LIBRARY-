import 'package:uuid/uuid.dart';

class Book {
  final String id;
  final String title;
  final String author;
  final String? coverUrl;
  final String? content;
  final String? textUrl;

  Book({
    required this.id,
    required this.title,
    required this.author,
    this.coverUrl,
    this.content,
    this.textUrl,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] ?? const Uuid().v4(),
      title: json['title'] ?? 'No title',
      author: json['author'] ?? 'No author',
      coverUrl: json['coverUrl'] ?? '',
      content: json['content'], 
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'coverUrl': coverUrl,
      'content': content, 
    };
  }

  factory Book.fromMap(Map<String, dynamic> map) {
    return Book(
      id: map['id'] ?? const Uuid().v4(),
      title: map['title'],
      author: map['author'],
      coverUrl: map['coverUrl'],
      content: map['content'], 
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Book &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
