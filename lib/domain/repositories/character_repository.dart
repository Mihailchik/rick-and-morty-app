import '../entities/character.dart';

abstract class CharacterRepository {
  Future<List<Character>> getRemoteCharacters(int page);
  Future<List<Character>> getCachedCharacters(int page);
  Future<List<Character>> getFavorites();
  Future<void> setFavorite(int id, bool isFavorite);
}
