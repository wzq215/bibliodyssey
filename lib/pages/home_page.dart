import 'package:bibliodyssey/models/book.dart';
import 'package:flutter/material.dart';

// import '../models/book.dart';
// import 'package:bibliodyssey/models/book.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Book> _books = [];

  void _addBook() {
    setState(() {
      _books.add(
        Book(
          title: '书名 ${_books.length + 1}',
          author: '作者',
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('我的书架'),
        centerTitle: true,
      ),
      body: _books.isEmpty
          ? const Center(
              child: Text(
                '还没有书，点击右下角添加一本吧 📚',
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: _books.length,
              itemBuilder: (context, index) {
                final book = _books[index];
                return ListTile(
                  leading: const Icon(Icons.book),
                  title: Text(book.title),
                  subtitle: Text(book.author),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addBook,
        child: const Icon(Icons.add),
      ),
    );
  }
}