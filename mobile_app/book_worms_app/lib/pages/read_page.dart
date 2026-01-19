import 'package:flutter/material.dart';
import '../socket_service.dart';
import '../widgets/book_card.dart';

class ReadPage extends StatefulWidget {
  const ReadPage({super.key});

  @override
  State<ReadPage> createState() => _ReadPageState();
}

class _ReadPageState extends State<ReadPage> {
  List<List<String>> books = [];

  Future<void> loadBooks() async {
    final response = await SocketService.sendMessage("GET_BOOKS");
    books = response
        .split("\n")
        .map((e) => e.split("|"))
        .where((b) => b[3] == "READ")
        .toList();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Read")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: books.length,
        itemBuilder: (_, i) {
          final b = books[i];
          return BookCard(
            title: b[1],
            author: b[2],
            rating: b[4],
            startDate: b[5]?.split("T").first,
            endDate: b[6]?.split("T").first,
            onDelete: () async {
              await SocketService.sendMessage("DELETE|${b[0]}");
              loadBooks();
            },
          );
        },
      ),
    );
  }
}