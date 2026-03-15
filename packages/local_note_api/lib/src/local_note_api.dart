import 'dart:async';

import 'package:note_api/note_api.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

/// The version of the database.
const databaseVersion = 1;

/// The name of the database file.
const databaseName = 'notes.db';

/// The name of the folder table.
const folderTable = 'folders';

/// The name of the note table.
const noteTable = 'notes';

/// The SQL query to create the folder table.
const createFolderTableQuery =
    '''
  CREATE TABLE IF NOT EXISTS $folderTable (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL
  )
''';

/// The SQL query to create the note table.
const createNoteTableQuery =
    '''
  CREATE TABLE IF NOT EXISTS $noteTable (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    folder_id INTEGER REFERENCES $folderTable(id) ON DELETE SET NULL,
    title TEXT NOT NULL,
    content TEXT
  )
''';

/// The SQL query to drop the note table.
const dropNoteTableQuery = 'DROP TABLE IF EXISTS $noteTable';

/// The SQL query to drop the folder table.
const dropFolderTableQuery = 'DROP TABLE IF EXISTS $folderTable';

/// {@template local_note_api}
/// A Flutter package to manage local notes using SQLite database.
/// {@endtemplate}
class LocalNoteApi implements NoteApi {
  /// {@macro local_note_api}
  LocalNoteApi();

  Database? _db;

  Future<Database> get _database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final docDir = await getApplicationDocumentsDirectory();

    final path = join(docDir.path, databaseName);

    void onCreate(Database db, int version) async {
      await db.execute(createFolderTableQuery);
      await db.execute(createNoteTableQuery);
    }

    void onUpgrade(Database db, int oldVersion, int newVersion) async {
      if (oldVersion < newVersion) {
        await db.execute(dropFolderTableQuery);
        await db.execute(dropNoteTableQuery);
        onCreate(db, newVersion);
      }
    }

    void onDowngrade(Database db, int oldVersion, int newVersion) async {
      if (oldVersion > newVersion) {
        await db.execute(dropFolderTableQuery);
        await db.execute(dropNoteTableQuery);
        onCreate(db, newVersion);
      }
    }

    void onConfigure(Database db) async {
      await db.execute('PRAGMA foreign_keys = ON');
    }

    return await openDatabase(
      path,
      version: databaseVersion,
      onConfigure: onConfigure,
      onCreate: onCreate,
      onUpgrade: onUpgrade,
      onDowngrade: onDowngrade,
    );
  }

  @override
  Future<void> close() async {
    if (_db != null && _db!.isOpen) {
      await _db!.close();
      _db = null;
    }
  }

  @override
  Future<int> deleteFolder(int folderId) async {
    try {
      final db = await _database;

      final deletedRows = await db.delete(
        folderTable,
        where: 'id = ?',
        whereArgs: [folderId],
      );

      if (deletedRows == 0) {
        throw FolderNotFoundException();
      }

      return folderId;
    } on FolderNotFoundException {
      rethrow;
    } catch (e) {
      throw NoteApiException('Failed to delete folder.');
    }
  }

  @override
  Future<int> deleteNote(int noteId) async {
    try {
      final db = await _database;

      final deletedRows = await db.delete(
        noteTable,
        where: 'id = ?',
        whereArgs: [noteId],
      );

      if (deletedRows == 0) {
        throw NoteNotFoundException();
      }

      return noteId;
    } on NoteNotFoundException {
      rethrow;
    } catch (e) {
      throw NoteApiException('Failed to delete note.');
    }
  }

  @override
  Future<List<Folder>> getFolders() async {
    try {
      final db = await _database;

      final folders = await db.query(folderTable);

      return folders.map(Folder.fromMap).toList();
    } catch (e) {
      throw NoteApiException('Failed to get folders.');
    }
  }

  @override
  Future<List<Note>> getNotes() async {
    try {
      final db = await _database;

      final notes = await db.query(noteTable);

      return notes.map(Note.fromMap).toList();
    } catch (e) {
      throw NoteApiException('Failed to get notes.');
    }
  }

  @override
  Future<Folder> addFolder(String name) async {
    try {
      final db = await _database;

      final newFolderId = await db.insert(folderTable, {'name': name});

      return await getFolder(newFolderId);
    } on FolderNotFoundException {
      rethrow;
    } catch (e) {
      throw NoteApiException('Failed to add folder.');
    }
  }

  @override
  Future<Note> addNote(String title, String content, {int? folderId}) async {
    try {
      final db = await _database;

      final newNoteId = await db.insert(noteTable, {
        'title': title,
        'content': content,
        'folder_id': ?folderId,
      });

      return await getNote(newNoteId);
    } on NoteNotFoundException {
      rethrow;
    } catch (e) {
      throw NoteApiException('Failed to add note.');
    }
  }

  @override
  Future<Folder> getFolder(int folderId) async {
    try {
      final db = await _database;

      final folders = await db.query(
        folderTable,
        where: 'id = ?',
        whereArgs: [folderId],
      );

      if (folders.isEmpty) {
        throw FolderNotFoundException();
      }

      return Folder.fromMap(folders.first);
    } on FolderNotFoundException {
      rethrow;
    } catch (e) {
      throw NoteApiException('Failed to get folder.');
    }
  }

  @override
  Future<Note> getNote(int noteId) async {
    try {
      final db = await _database;

      final notes = await db.query(
        noteTable,
        where: 'id = ?',
        whereArgs: [noteId],
      );

      if (notes.isEmpty) {
        throw NoteNotFoundException();
      }

      return Note.fromMap(notes.first);
    } on NoteNotFoundException {
      rethrow;
    } catch (e) {
      throw NoteApiException('Failed to get note.');
    }
  }

  @override
  Future<Folder> updateFolder(int folderId, {String? name}) async {
    try {
      final db = await _database;

      final updatedRows = await db.update(
        folderTable,
        {'name': ?name},
        where: 'id = ?',
        whereArgs: [folderId],
      );

      if (updatedRows == 0) {
        throw FolderNotFoundException();
      }

      return await getFolder(folderId);
    } on FolderNotFoundException {
      rethrow;
    } catch (e) {
      throw NoteApiException('Failed to update folder.');
    }
  }

  @override
  Future<Note> updateNote(
    int noteId, {
    int? folderId,
    String? title,
    String? content,
  }) async {
    try {
      final db = await _database;

      final updatedRows = await db.update(
        noteTable,
        {
          'title': ?title,
          'content': ?content,
          'folder_id': ?folderId,
        },
        where: 'id = ?',
        whereArgs: [noteId],
      );

      if (updatedRows == 0) {
        throw NoteNotFoundException();
      }

      return await getNote(noteId);
    } on NoteNotFoundException {
      rethrow;
    } catch (e) {
      throw NoteApiException('Failed to update note.');
    }
  }
}
