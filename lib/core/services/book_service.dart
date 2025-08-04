import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/book_model.dart';

class BookService {
  static Future<List<Book>> fetchGutendexBooks() async {
    final response = await http.get(Uri.parse('https://gutendex.com/books'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final results = data['results'] as List;

      return results.map((json) {
        String? txtUrl;

        final formats = json['formats'] as Map<String, dynamic>;
        formats.forEach((key, value) {
          if (key.startsWith('text/plain')) {
            txtUrl = value;
          }
        });

        return Book(
          id: json['id'].toString(),
          title: json['title'] ?? 'No title',
          author: (json['authors'] != null && (json['authors'] as List).isNotEmpty)
              ? json['authors'][0]['name']
              : 'No author',
          coverUrl: formats['image/jpeg'],
          content: null,
          textUrl: txtUrl,
        );
      }).toList();
    } else {
      throw Exception('Failed to fetch books from Gutendex');
    }
  }

  static Future<String?> fetchGutendexBookContent(String txtUrl) async {
    final response = await http.get(Uri.parse(txtUrl));
    if (response.statusCode == 200) {
      return response.body;
    }
    return null;
  }
}
