import 'package:flutter/material.dart';
import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';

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
      _hasMore = true;
      _error = null;
    }

    if (!_hasMore) return;

    _isLoading = true;
    if (_characters.isEmpty) notifyListeners();

    try {
      if (_page == 1 && !refresh) {
        final cached = await _repository.getCachedCharacters(_page);
        if (cached.isNotEmpty) {
          _characters = List.from(cached);
          notifyListeners();
        }
      }

      final remoteCharacters = await _repository.getRemoteCharacters(_page);

      if (remoteCharacters.isEmpty) {
        _hasMore = false;
      } else {
        if (_page == 1) {
          _characters = remoteCharacters;
        } else {
          _characters.addAll(remoteCharacters);
        }
        _page++;
      }
    } catch (e) {
      _error = e.toString();

      // Offline support: try to load next page from cache if network fails
      if (_characters.isNotEmpty) {
        try {
          final cachedFallback = await _repository.getCachedCharacters(_page);
          if (cachedFallback.isNotEmpty) {
            _error = null;
            if (_page == 1) {
              _characters = cachedFallback;
            } else {
              final newIds = cachedFallback.map((e) => e.id).toSet();
              final currentIds = _characters.map((e) => e.id).toSet();
              if (!newIds.every((id) => currentIds.contains(id))) {
                _characters.addAll(cachedFallback);
              }
            }
            _page++;
          } else {
            if (_page > 1) _hasMore = false;
          }
        } catch (_) {}
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(Character character) async {
    final index = _characters.indexWhere((c) => c.id == character.id);
    if (index != -1) {
      final newStatus = !character.isFavorite;
      _characters[index].isFavorite = newStatus;
      notifyListeners();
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
