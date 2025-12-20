import 'package:flutter/foundation.dart';
import '../local/database_helper.dart';
import '../models/character.dart';
import '../remote/api_service.dart';

class CharacterRepository {
  final ApiService _apiService;
  final DatabaseHelper _dbHelper;

  CharacterRepository({
    required ApiService apiService,
    required DatabaseHelper dbHelper,
  })  : _apiService = apiService,
        _dbHelper = dbHelper;

  Future<List<Character>> getCachedCharacters(int page) async {
    return await _dbHelper.getCharacters(limit: 20, offset: (page - 1) * 20);
  }

  Future<List<Character>> getRemoteCharacters(int page) async {
    try {
      final remoteCharacters = await _apiService.fetchCharacters(page);
      await _dbHelper.insertBatch(remoteCharacters);
      return await _dbHelper.getCharacters(limit: 20, offset: (page - 1) * 20);
    } catch (e) {
      debugPrint('Repository: Remote fetch failed: $e');
      rethrow;
    }
  }

  // Legacy (можно оставить или убрать, но мы уже перешли на новую схему)
  Future<List<Character>> getCharacters(int page) async {
    // В старой логике это был Network First.
    // Но теперь провайдер вызывает getCached / getRemote сам.
    // Оставлю заглушку
    return await getRemoteCharacters(page);
  }

  Future<void> setFavorite(int id, bool isFavorite) async {
    await _dbHelper.toggleFavorite(id, isFavorite);
  }

  Future<List<Character>> getFavorites() async {
    return await _dbHelper.getFavorites();
  }

  // DEBUG
  Future<void> clearCache() async {
    await _dbHelper.clearDB();
  }
}
