import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const FavoritesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });

          if (index == 1) {
            context.read<FavoritesProvider>().loadFavorites();
          }
        },
        // Используем Rounded иконки для соответствия стилю
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.people_alt_rounded), // Новая иконка "Персонажи"
            label: 'Characters',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_rounded), // Rounded звезда
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
