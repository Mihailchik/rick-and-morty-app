import 'package:flutter/material.dart';
import '../../data/models/character.dart';
import '../../data/repositories/character_repository.dart';

class CharacterProvider extends ChangeNotifier {
  final CharacterRepository _repository;

  List<Character> _characters = [];
  bool _isLoading = false;
  String? _error;
  int _page = 1;
  bool _hasMore = true;

  CharacterProvider(this._repository);

  List<Character> get characters => _characters;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hasMore => _hasMore;

  Future<void> loadCharacters({bool refresh = false}) async {
    if (_isLoading) return;
    if (refresh) {
      _page = 1;
      _characters = [];
      _hasMore = true;
      _error = null;
    }

    if (!_hasMore) return;

    _isLoading = true;
    notifyListeners();

    try {
      final newCharacters = await _repository.getCharacters(_page);

      if (newCharacters.isEmpty) {
        _hasMore = false;
      } else {
        _characters.addAll(newCharacters);
        _page++;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(Character character) async {
    final index = _characters.indexWhere((c) => c.id == character.id);
    if (index != -1) {
      // 1. Вычисляем новое состояние
      final newStatus = !character.isFavorite;

      // 2. Обновляем в памяти (Optimistic Update)
      _characters[index].isFavorite = newStatus;
      notifyListeners();

      // 3. Отправляем в БД уже вычисленное значение
      await _repository.setFavorite(character.id, newStatus);
    }
  }

  void setFavoriteLocally(int id, bool isFav) {
    final index = _characters.indexWhere((c) => c.id == id);
    if (index != -1) {
      if (_characters[index].isFavorite != isFav) {
        _characters[index].isFavorite = isFav;
        notifyListeners();
      }
    }
  }
}
