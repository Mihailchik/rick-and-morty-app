import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/character.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('rick_and_morty_v2.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE characters (
        id INTEGER PRIMARY KEY,
        name TEXT,
        status TEXT,
        species TEXT,
        gender TEXT,
        image TEXT,
        origin TEXT,
        location TEXT,
        isFavorite INTEGER
      )
    ''');
  }

  // --- CRUD Methods ---

  Future<void> insertCharacter(Character character) async {
    final db = await instance.database;

    final existing = await db.query(
      'characters',
      where: 'id = ?',
      whereArgs: [character.id],
    );

    if (existing.isNotEmpty) {
      final currentIsFav = existing.first['isFavorite'] as int;
      final charToUpdate = character.toMap();
      charToUpdate['isFavorite'] = currentIsFav;

      await db.update(
        'characters',
        charToUpdate,
        where: 'id = ?',
        whereArgs: [character.id],
      );
    } else {
      await db.insert('characters', character.toMap());
    }
  }

  Future<void> insertBatch(List<Character> characters) async {
    for (var char in characters) {
      await insertCharacter(char);
    }
  }

  Future<List<Character>> getCharacters(
      {int limit = 20, int offset = 0}) async {
    final db = await instance.database;
    final result = await db.query(
      'characters',
      limit: limit,
      offset: offset,
      orderBy: 'id ASC',
    );
    return result.map((json) => Character.fromMap(json)).toList();
  }

  Future<List<Character>> getFavorites() async {
    final db = await instance.database;
    final result = await db.query(
      'characters',
      where: 'isFavorite = ?',
      whereArgs: [1],
      orderBy: 'name ASC',
    );
    return result.map((json) => Character.fromMap(json)).toList();
  }

  Future<void> toggleFavorite(int id, bool isFav) async {
    final db = await instance.database;
    await db.update(
      'characters',
      {'isFavorite': isFav ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DEBUG: Полная очистка
  Future<void> clearDB() async {
    final db = await instance.database;
    await db.delete('characters');
  }
}
