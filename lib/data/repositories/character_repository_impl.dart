import 'package:flutter/foundation.dart';
import '../../domain/repositories/character_repository.dart';
import '../../domain/entities/character.dart';
import '../local/database_helper.dart';
import '../remote/api_service.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final ApiService _apiService;
  final DatabaseHelper _dbHelper;

  CharacterRepositoryImpl({
    required ApiService apiService,
    required DatabaseHelper dbHelper,
  })  : _apiService = apiService,
        _dbHelper = dbHelper;

  @override
  Future<List<Character>> getCachedCharacters(int page) async {
    return await _dbHelper.getCharacters(limit: 20, offset: (page - 1) * 20);
  }

  @override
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

  @override
  Future<void> setFavorite(int id, bool isFavorite) async {
    await _dbHelper.toggleFavorite(id, isFavorite);
  }

  @override
  Future<List<Character>> getFavorites() async {
    return await _dbHelper.getFavorites();
  }
}
