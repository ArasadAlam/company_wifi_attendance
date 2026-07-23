import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {

  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {

    if (_database != null) return _database!;

    _database = await _initDB('attendance.db');

    return _database!;
  }

  /// CREATE DATABASE
  Future<Database> _initDB(String filePath) async {

    final dbPath = await getDatabasesPath();

    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  /// CREATE TABLE
  Future _createDB(Database db, int version) async {

    await db.execute('''
CREATE TABLE attendance(
id INTEGER PRIMARY KEY AUTOINCREMENT,
name TEXT,
date TEXT,
checkIn TEXT,
checkOut TEXT,
status TEXT
)
''');
  }

  /// INSERT ATTENDANCE
  Future<int> insertAttendance(Map<String, dynamic> row) async {

    final db = await instance.database;

    return await db.insert('attendance', row);
  }

  /// GET ATTENDANCE BY DATE
  Future<List<Map<String, dynamic>>> getAttendanceByDate(String date) async {

    final db = await instance.database;

    return await db.query(
      'attendance',
      where: 'date = ?',
      whereArgs: [date],
      orderBy: 'name',
    );
  }

  /// SEARCH ATTENDANCE
  Future<List<Map<String, dynamic>>> searchAttendance(
      String date,
      String name,
      ) async {

    final db = await instance.database;

    return await db.query(
      'attendance',
      where: 'date = ? AND name LIKE ?',
      whereArgs: [date, '%$name%'],
      orderBy: 'name',
    );
  }

}