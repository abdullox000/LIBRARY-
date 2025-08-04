import 'package:flutter/material.dart';
import 'package:libroly/core/services/book_service.dart';

class ReaderScreen extends StatefulWidget {
  final String title;
  final String txtUrl;

  const ReaderScreen({super.key, required this.title, required this.txtUrl});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  String? content;
  bool isLoading = true;
  late ScrollController _scrollController;
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_updateProgress);
    loadBookContent();
  }

  void _updateProgress() {
    if (!_scrollController.hasClients || !_scrollController.position.hasContentDimensions) return;
    final max = _scrollController.position.maxScrollExtent;
    final current = _scrollController.position.pixels;
    setState(() {
      _progress = (current / max).clamp(0.0, 1.0);
    });
  }

  Future<void> loadBookContent() async {
    final text = await BookService.fetchGutendexBookContent(widget.txtUrl);
    setState(() {
      content = text;
      isLoading = false;
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateProgress);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFCF9),
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text(widget.title, style: const TextStyle(fontSize: 18)),
        actions: [
          IconButton(
            icon: const Icon(Icons.format_size),
            onPressed: () {
            },
          )
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : content == null
              ? const Center(child: Text("Matn topilmadi."))
              : Column(
                  children: [
                    LinearProgressIndicator(
                      value: _progress,
                      minHeight: 4,
                      color: Colors.deepPurple,
                      backgroundColor: Colors.deepPurple.withOpacity(0.2),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        child: SingleChildScrollView(
                          controller: _scrollController,
                          physics: const BouncingScrollPhysics(),
                          child: SelectableText(
                            content!,
                            style: const TextStyle(
                              fontSize: 18,
                              fontFamily: 'Georgia',
                              height: 1.6,
                              color: Color(0xFF2E2E2E),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
    );
  }
}
