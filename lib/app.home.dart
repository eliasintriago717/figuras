import 'package:flutter/material.dart';
import 'package:figuras/pages/triangulo.page.dart';
import 'package:figuras/pages/circulo.page.dart';
import 'package:figuras/pages/rectangulo.page.dart';

class AppHome extends StatefulWidget {
  final String title;

  const AppHome({super.key, required this.title});

  @override
  State<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<AppHome> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    TrianguloPage(),
    CirculoPage(),
    RectanguloPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.change_history_outlined),
            selectedIcon: Icon(Icons.change_history),
            label: 'Triángulo',
          ),
          NavigationDestination(
            icon: Icon(Icons.circle_outlined),
            selectedIcon: Icon(Icons.circle),
            label: 'Círculo',
          ),
          NavigationDestination(
            icon: Icon(Icons.crop_square_outlined),
            selectedIcon: Icon(Icons.crop_square),
            label: 'Rectángulo',
          ),
        ],
      ),
    );
  }
}