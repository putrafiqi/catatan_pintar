import 'dart:async';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class CoreLocalDatabase {
  CoreLocalDatabase._privateConstructor();

  static final CoreLocalDatabase instance =
      CoreLocalDatabase._privateConstructor();

  static Database? _database;

  final List<String> _createScripts = [];

  final List<String> _tableNames = [];

  void registerTable({required String createQuery, required String tableName}) {
    _createScripts.add(createQuery);
    _tableNames.add(tableName);
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    final docDir = await getApplicationDocumentsDirectory();
    final path = join(docDir.path, 'app_database.db');

    return await openDatabase(
      path,
      version: 1,
      onConfigure: _onConfigure,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onDowngrade: _onDowngrade,
    );
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _onCreate(Database db, int version) async {
    for (final script in _createScripts) {
      await db.execute(script);
    }
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (_tableNames.isNotEmpty) {
      for (final table in _tableNames) {
        await db.execute('DROP TABLE IF EXISTS $table');
      }
      await _onCreate(db, newVersion);
    }
  }

  Future<void> _onDowngrade(Database db, int oldVersion, int newVersion) async {
    if (_tableNames.isNotEmpty) {
      for (final table in _tableNames) {
        await db.execute('DROP TABLE IF EXISTS $table');
      }
      await _onCreate(db, newVersion);
    }
  }

  Future<void> close() async {
    if (_database != null && _database!.isOpen) {
      await _database!.close();
      _database = null;
    }
  }
}
