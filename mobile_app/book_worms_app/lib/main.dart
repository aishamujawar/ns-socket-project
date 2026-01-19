import 'package:flutter/material.dart';
import 'theme.dart';
import 'pages/home_page.dart';
import 'pages/to_read_page.dart';
import 'pages/read_page.dart';
import 'pages/add_book_page.dart';

void main() {
  runApp(const BookWormsApp());
}

class BookWormsApp extends StatefulWidget {
  const BookWormsApp({super.key});

  @override
  State<BookWormsApp> createState() => _BookWormsAppState();
}

class _BookWormsAppState extends State<BookWormsApp> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        onNavigate: (i) => setState(() => index = i),
      ),
      const ToReadPage(),
      const ReadPage(),
      const AddBookPage(),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: Scaffold(
        body: pages[index],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: index,
          onTap: (i) => setState(() => index = i),
          backgroundColor: AppTheme.emerald,
          selectedItemColor: AppTheme.gold,
          unselectedItemColor: AppTheme.cream.withOpacity(0.6),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark),
              label: "To Read",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book),
              label: "Read",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add),
              label: "Add",
            ),
          ],
        ),
      ),
    );
  }
}