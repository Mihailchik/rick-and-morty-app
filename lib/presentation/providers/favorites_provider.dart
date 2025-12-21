import 'package:flutter/material.dart';
import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';

enum SortOption { name, status }

class FavoritesProvider extends ChangeNotifier {
  final CharacterRepository _repository;

  List<Character> _favorites = [];
  SortOption _currentSort = SortOption.name;

  FavoritesProvider(this._repository);

  List<Character> get favorites => _favorites;
  SortOption get currentSort => _currentSort;

  Future<void> loadFavorites() async {
    _favorites = await _repository.getFavorites();
    _sortList();
    notifyListeners();
  }

  Future<void> removeFavorite(Character character) async {
    // Явно ставим false
    await _repository.setFavorite(character.id, false);

    _favorites.removeWhere((c) => c.id == character.id);
    notifyListeners();
  }

  void setSortOption(SortOption option) {
    _currentSort = option;
    _sortList();
    notifyListeners();
  }

  void _sortList() {
    if (_currentSort == SortOption.name) {
      _favorites.sort((a, b) => a.name.compareTo(b.name));
    } else {
      _favorites.sort((a, b) => a.status.compareTo(b.status));
    }
  }
}
