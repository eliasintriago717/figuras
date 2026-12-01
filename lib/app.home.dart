import 'package:flutter/material.dart';
import 'package:figuras/pages/triangulo.page.dart';

class AppHome extends StatelessWidget {
  final String title;

  const AppHome({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: const TrianguloPage(),
    );
  }
}