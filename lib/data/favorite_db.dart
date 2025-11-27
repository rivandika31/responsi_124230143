import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class FavoriteDB {
  static Database? _db;


  static Future<Database> init() async {
    if (_db != null) return _db!;
    final path = join(await getDatabasesPath(), 'favorite.db');
    _db = await openDatabase(path, version: 1, onCreate: (db, v) async {
      await db.execute('''
        CREATE TABLE favorites(
          id TEXT PRIMARY KEY,
          name TEXT,
          city TEXT,
          pictureId TEXT,
          rating REAL
        )
      ''');
    });
    return _db!;
  }


  static Future<void> insert(Map<String, dynamic> data) async {
    final db = await init();
    await db.insert('favorites', data, conflictAlgorithm: ConflictAlgorithm.replace);
  }


  static Future<void> delete(String id) async {
    final db = await init();
    await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }


  static Future<List<Map<String, dynamic>>> getAll() async {
    final db = await init();
    return db.query('favorites');
  }


  static Future<bool> exists(String id) async {
    final db = await init();
    final res = await db.query('favorites', where: 'id = ?', whereArgs: [id]);
    return res.isNotEmpty;
  }
}