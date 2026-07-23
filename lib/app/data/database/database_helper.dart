import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {

  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {

    if (_database != null) return _database!;

    _database = await _initDB("attendance.db");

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
      CREATE TABLE leaders(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        employeeId TEXT,
        department TEXT,
        designation TEXT,
        phone TEXT,
        email TEXT,
        location TEXT,
        shift TEXT,
        date TEXT,
        remarks TEXT,
        latitude TEXT,
        longitude TEXT,
        checkIn TEXT,
        checkOut TEXT,
        status TEXT
      )
    ''');
  }

  /// INSERT
  Future<int> insertLeader(Map<String, dynamic> data) async {

    final db = await instance.database;

    return await db.insert(
      "leaders",
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// GET ALL
  Future<List<Map<String, dynamic>>> getAllAttendance() async {

    final db = await instance.database;

    return await db.query(
      "leaders",
      orderBy: "id DESC",
    );
  }

  /// DATE FILTER
  Future<List<Map<String, dynamic>>> getLeadersByDate(String date) async {

    final db = await instance.database;

    return await db.query(
      "leaders",
      where: "date = ?",
      whereArgs: [date],
      orderBy: "id DESC",
    );
  }

  /// NAME + DATE SEARCH
  Future<List<Map<String, dynamic>>> searchAttendance(
      String name,
      String date) async {

    final db = await instance.database;

    return await db.query(
      "leaders",
      where: "name LIKE ? AND date = ?",
      whereArgs: ['%$name%', date],
      orderBy: "id DESC",
    );
  }

  /// UPDATE
  Future<int> updateLeader(int id, Map<String, dynamic> data) async {

    final db = await instance.database;

    return await db.update(
      "leaders",
      data,
      where: "id = ?",
      whereArgs: [id],
    );
  }

  /// DELETE
  Future<int> deleteLeader(int id) async {

    final db = await instance.database;

    return await db.delete(
      "leaders",
      where: "id = ?",
      whereArgs: [id],
    );
  }
}