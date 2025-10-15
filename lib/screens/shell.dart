import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:store_app/screens/category_page.dart';
import 'package:store_app/screens/favorites_page.dart';

class Shell extends StatefulWidget {
  const Shell({super.key});
  static const String id = '/Shell';

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _current = 0;

  final _pages = const [CategoryPage(), FavoritesPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          _current == 0 ? 'New Trend' : 'Favorites',
          style: const TextStyle(color: Colors.black),
        ),
        actions: [
          if (_current == 0)
            IconButton(
              onPressed: () {},
              icon: const Icon(FontAwesomeIcons.cartPlus, color: Colors.black),
            ),
        ],
      ),
      body: IndexedStack(index: _current, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
        currentIndex: _current,
        onTap: (i) => setState(() => _current = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home, color: Colors.black),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite, color: Colors.black),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
