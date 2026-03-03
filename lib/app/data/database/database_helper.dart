import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {

  // Singleton Instance
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  // Database Getter
  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('company_attendance.db');
    return _database!;
  }

  // Initialize Database
  Future<Database> _initDB(String filePath) async {

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // Create All Tables
  Future<void> _createDB(Database db, int version) async {

    // Employees Table
    await db.execute('''
      CREATE TABLE employees(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        employeeId TEXT,
        phone TEXT,
        email TEXT,
        position TEXT,
        department TEXT,
        gender TEXT,
        salary TEXT,
        address TEXT,
        joiningDate TEXT
      )
    ''');

    // Employee Attendance Table
    await db.execute('''
      CREATE TABLE attendance(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        employeeId INTEGER,
        date TEXT,
        status TEXT
      )
    ''');

    // Leaders Table
    await db.execute('''
      CREATE TABLE leaders(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        department TEXT,
        date TEXT,
        checkIn TEXT,
        checkOut TEXT,
        status TEXT,
        latitude TEXT,
        longitude TEXT,
        taskAssigned TEXT,
        taskCompleted TEXT,
        notes TEXT
      )
    ''');

    // Leader Attendance Table
    await db.execute('''
      CREATE TABLE leader_attendance(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        department TEXT,
        date TEXT,
        checkIn TEXT,
        checkOut TEXT,
        latitude TEXT,
        longitude TEXT,
        distance TEXT,
        status TEXT
      )
    ''');

    // Location Table
    await db.execute('''
      CREATE TABLE location(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        latitude TEXT,
        longitude TEXT
      )
    ''');
  }

}