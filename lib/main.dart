import 'package:flutter/material.dart';
import 'package:printo_site/header_page.dart';
import 'package:printo_site/admin_page.dart';
import 'package:printo_site/category_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Printo Site',
      initialRoute: '/header',
      routes: {
        '/header': (context) => const HeaderPage(),
        '/admin': (context) => const AdminPage(),
        '/categories': (context) => const CategoryPage(),
      },
    );
  }
}
