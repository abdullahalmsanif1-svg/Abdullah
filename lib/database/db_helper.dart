import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
class DBHelper {
  DBHelper._();
  static final DBHelper instance = DBHelper._();

  static Database? _db;

  Future<Database> get db async {
    _db ??= await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), "care_car.db");

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute("""
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            user TEXT NOT NULL UNIQUE,
            pass TEXT NOT NULL
          )
        """);

        await db.execute("""
          CREATE TABLE cars (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            model TEXT NOT NULL,
            plate TEXT NOT NULL,
            year TEXT
          )
        """);

        await db.execute("""
          CREATE TABLE services (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            car_id INTEGER NOT NULL,
            type TEXT NOT NULL,
            FOREIGN KEY (car_id) REFERENCES cars (id) ON DELETE CASCADE
          )
        """);
      },
    );
  }
}