import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../model/user_model.dart';

class DBHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }

  initDb() async {
    String path = join(await getDatabasesPath(), 'users.db');
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE users(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          phone TEXT,
          location TEXT
        )
      ''');
    });
  }

  Future<int> insertUser({required User user}) async {
    var database = await db;
    return await database.insert('users', user.toMap());
  }

  Future<List<User>> getUsers() async {
    var database = await db;
    List<Map<String, dynamic>> maps = await database.query('users');
    return maps.map((e) => User.fromMap(e)).toList();
  }

  Future<int> updateUser(User user) async {
    var database = await db;
    return await database.update('users', user.toMap(),
        where: 'id = ?', whereArgs: [user.id]);
  }

  Future<int> deleteUser(int id) async {
    var database = await db;
    return await database.delete('users', where: 'id = ?', whereArgs: [id]);
  }
}
