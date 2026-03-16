import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../local_note_data_source.dart';

class SqfliteLocalNoteDataSource implements LocalNoteDataSource {
  SqfliteLocalNoteDataSource._internal();

  factory SqfliteLocalNoteDataSource() {
    return SqfliteLocalNoteDataSource._internal();
  }

  Database? _db;

  Future<Database> get _database async {
    if (_db != null) return _db!;
    _db = await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    final dirDoc = await getApplicationDocumentsDirectory();
    final path = join(
      dirDoc.path,
      SqfliteLocalNoteDataSourceConstant.databaseName,
    );

    void onConfigure(Database db) async {
      await db.execute('PRAGMA foreign_keys = ON');
    }

    void onCreate(Database db, int version) async {
      await db.execute(
        SqfliteLocalNoteDataSourceConstant.createFolderTableQuery,
      );

      await db.execute(
        SqfliteLocalNoteDataSourceConstant.createNoteTableQuery,
      );
    }

    void onUpgrade(Database db, int oldVersion, int newVersion) async {
      //TODO: implement onUpgrade
    }

    void onDowngrade(Database db, int oldVersion, int newVersion) async {
      //TODO: implement onDowngrade
    }

    void onOpen(Database db) async {
      //TODO: implement onOpen
    }

    return await openDatabase(
      path,
      version: SqfliteLocalNoteDataSourceConstant.databaseVersion,
      onConfigure: onConfigure,
      onCreate: onCreate,
      onUpgrade: onUpgrade,
      onDowngrade: onDowngrade,
      onOpen: onOpen,
    );
  }

  @override
  Future<int> addFolder(String name) async {
    try {
      final db = await _database;

      final id = await db.insert(
        SqfliteLocalNoteDataSourceConstant.folderTable,
        {
          SqfliteLocalNoteDataSourceConstant.folderNameColumn: name,
        },
      );

      return id;
    } catch (e) {
      throw LocalNoteDataSourceException();
    }
  }

  @override
  Future<int> addNote(String title, String content, {int? folderId}) async {
    try {
      final db = await _database;

      final id = await db.insert(
        SqfliteLocalNoteDataSourceConstant.noteTable,
        {
          SqfliteLocalNoteDataSourceConstant.noteTitleColumn: title,
          SqfliteLocalNoteDataSourceConstant.noteContentColumn: content,
          SqfliteLocalNoteDataSourceConstant.noteFolderIdColumn: ?folderId,
        },
      );

      return id;
    } catch (e) {
      throw LocalNoteDataSourceException();
    }
  }

  @override
  Future<int> deleteFolder(int id) async {
    try {
      final db = await _database;

      final result = await db.delete(
        SqfliteLocalNoteDataSourceConstant.folderTable,
        where: '${SqfliteLocalNoteDataSourceConstant.folderIdColumn} = ?',
        whereArgs: [id],
      );

      if (result == 0) {
        throw NotFoundFolderException();
      }

      return id;
    } on NotFoundFolderException {
      rethrow;
    } catch (e) {
      throw LocalNoteDataSourceException();
    }
  }

  @override
  Future<int> deleteNote(int id) async {
    try {
      final db = await _database;

      final result = await db.delete(
        SqfliteLocalNoteDataSourceConstant.noteTable,
        where: '${SqfliteLocalNoteDataSourceConstant.noteIdColumn} = ?',
        whereArgs: [id],
      );

      if (result == 0) {
        throw NotFoundNoteException();
      }

      return id;
    } on NotFoundNoteException {
      rethrow;
    } catch (e) {
      throw LocalNoteDataSourceException();
    }
  }

  @override
  Future<Folder> getFolder(int id) async {
    try {
      final db = await _database;

      final result = await db.query(
        SqfliteLocalNoteDataSourceConstant.folderTable,
        where: '${SqfliteLocalNoteDataSourceConstant.folderIdColumn} = ?',
        whereArgs: [id],
      );

      if (result.isEmpty) {
        throw NotFoundFolderException();
      }

      return Folder.fromMap(result.first);
    } on NotFoundFolderException {
      rethrow;
    } catch (e) {
      throw LocalNoteDataSourceException();
    }
  }

  @override
  Future<List<Folder>> getFolders() async {
    try {
      final db = await _database;

      final result = await db.query(
        SqfliteLocalNoteDataSourceConstant.folderTable,
      );

      return result.map(Folder.fromMap).toList();
    } catch (e) {
      throw LocalNoteDataSourceException();
    }
  }

  @override
  Future<Note> getNote(int id) async {
    try {
      final db = await _database;

      final result = await db.query(
        SqfliteLocalNoteDataSourceConstant.noteTable,
        where: '${SqfliteLocalNoteDataSourceConstant.noteIdColumn} = ?',
        whereArgs: [id],
      );

      if (result.isEmpty) {
        throw NotFoundNoteException();
      }

      return Note.fromMap(result.first);
    } on NotFoundNoteException {
      rethrow;
    } catch (e) {
      throw LocalNoteDataSourceException();
    }
  }

  @override
  Future<List<Note>> getNotes() async {
    try {
      final db = await _database;

      final result = await db.query(
        SqfliteLocalNoteDataSourceConstant.noteTable,
      );

      return result.map(Note.fromMap).toList();
    } catch (e) {
      throw LocalNoteDataSourceException();
    }
  }

  @override
  Future<int> updateFolder(int id, {String? name}) async {
    try {
      final db = await _database;

      final result = await db.update(
        SqfliteLocalNoteDataSourceConstant.folderTable,
        {
          SqfliteLocalNoteDataSourceConstant.folderNameColumn: ?name,
        },
        where: '${SqfliteLocalNoteDataSourceConstant.folderIdColumn} = ?',
        whereArgs: [id],
      );

      if (result == 0) {
        throw NotFoundFolderException();
      }

      return id;
    } on NotFoundFolderException {
      rethrow;
    } catch (e) {
      throw LocalNoteDataSourceException();
    }
  }

  @override
  Future<int> updateNote(
    int id, {
    String? title,
    String? content,
    int? folderId,
  }) async {
    try {
      final db = await _database;

      final result = await db.update(
        SqfliteLocalNoteDataSourceConstant.noteTable,
        {
          SqfliteLocalNoteDataSourceConstant.noteTitleColumn: ?title,
          SqfliteLocalNoteDataSourceConstant.noteContentColumn: ?content,
          SqfliteLocalNoteDataSourceConstant.noteFolderIdColumn: ?folderId,
        },
        where: '${SqfliteLocalNoteDataSourceConstant.noteIdColumn} = ?',
        whereArgs: [id],
      );

      if (result == 0) {
        throw NotFoundNoteException();
      }

      return id;
    } on NotFoundNoteException {
      rethrow;
    } catch (e) {
      throw LocalNoteDataSourceException();
    }
  }

  @override
  Future<void> close() async {
    if (_db != null) {
      await _db!.close();
      _db = null;
    }
  }
}
