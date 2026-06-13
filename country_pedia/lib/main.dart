import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const WorldApp());
}

class WorldApp extends StatelessWidget {
  const WorldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'World Encyclopedia',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const HomePage(),
    );
  }
}