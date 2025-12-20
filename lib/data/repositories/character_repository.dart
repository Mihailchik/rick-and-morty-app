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
  }) : _apiService = apiService,
       _dbHelper = dbHelper;

  Future<List<Character>> getCharacters(int page) async {
    try {
      final remoteCharacters = await _apiService.fetchCharacters(page);
      await _dbHelper.insertBatch(remoteCharacters);
      return await _dbHelper.getCharacters(limit: 20, offset: (page - 1) * 20);
    } catch (e) {
      debugPrint('Repository: Network failed ($e), falling back to Cache');
      return await _dbHelper.getCharacters(limit: 20, offset: (page - 1) * 20);
    }
  }

  // Обновленный метод: принимает явно состояние, которое нужно установить
  Future<void> setFavorite(int id, bool isFavorite) async {
    await _dbHelper.toggleFavorite(id, isFavorite);
  }

  // Старый метод для совместимости, но лучше использовать setFavorite
  // Удаляем, чтобы не путаться.

  Future<List<Character>> getFavorites() async {
    return await _dbHelper.getFavorites();
  }
}
