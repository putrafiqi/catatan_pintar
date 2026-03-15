import 'dart:async';

import 'package:note_api/note_api.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rxdart/rxdart.dart';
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
  LocalNoteApi() {
    _init();
  }

  late final Database _db;

  late final _folderStreamController = BehaviorSubject<List<Folder>>.seeded(
    const [],
  );

  late final _noteStreamController = BehaviorSubject<List<Note>>.seeded(
    const [],
  );

  Future<void> _init() async {
    final docDir = await getApplicationDocumentsDirectory();

    final path = join(docDir.path, databaseName);

    void onCreate(Database db, int version) async {
      await db.execute(createFolderTableQuery);
      await db.execute(createNoteTableQuery);
    }

    void onOpen(Database db) async {
      final folders = await db.query(folderTable);
      final notes = await db.query(noteTable);

      _folderStreamController.add(folders.map(Folder.fromMap).toList());
      _noteStreamController.add(notes.map(Note.fromMap).toList());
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

    _db = await openDatabase(
      path,
      version: databaseVersion,
      onConfigure: onConfigure,
      onCreate: onCreate,
      onUpgrade: onUpgrade,
      onDowngrade: onDowngrade,
      onOpen: onOpen,
    );
  }

  @override
  Future<void> close() async {
    await _folderStreamController.close();
    await _noteStreamController.close();
    await _db.close();
  }

  @override
  Future<void> deleteFolder(int folderId) async {
    try {
      final folders = [..._folderStreamController.value];
      final folderIndex = folders.indexWhere((f) => f.id == folderId);

      if (folderIndex == -1) {
        throw FolderNotFoundException();
      }

      final deletedFolder = folders.removeAt(folderIndex);

      await _db.delete(
        folderTable,
        where: 'id = ?',
        whereArgs: [deletedFolder.id],
      );

      _folderStreamController.add(folders);
    } catch (e) {
      throw NoteApiException('Failed to delete folder: $e');
    }
  }

  @override
  Future<void> deleteNote(int noteId) async {
    try {
      final notes = [..._noteStreamController.value];
      final noteIndex = notes.indexWhere((n) => n.id == noteId);

      if (noteIndex == -1) {
        throw NoteNotFoundException();
      }

      final deletedNote = notes.removeAt(noteIndex);

      await _db.delete(noteTable, where: 'id = ?', whereArgs: [deletedNote.id]);

      _noteStreamController.add(notes);
    } catch (e) {
      throw NoteApiException('Failed to delete note: $e');
    }
  }

  @override
  Stream<List<Folder>> getFolders() =>
      _folderStreamController.asBroadcastStream();

  @override
  Stream<List<Note>> getNotes() => _noteStreamController.asBroadcastStream();

  @override
  Future<void> saveFolder(Folder folder) async {
    try {
      final folders = [..._folderStreamController.value];
      final folderIndex = folders.indexWhere((f) => f.id == folder.id);

      if (folderIndex != -1) {
        await _db.update(
          folderTable,
          folder.toMap(),
          where: 'id = ?',
          whereArgs: [folder.id],
        );

        folders[folderIndex] = folder;
      } else {
        final newFolderId = await _db.insert(folderTable, folder.toMap());

        final newFolder = folder.copyWith(id: newFolderId);

        folders.add(newFolder);
      }
      _folderStreamController.add(folders);
    } catch (e) {
      throw NoteApiException('Failed to save folder: $e');
    }
  }

  @override
  Future<void> saveNote(Note note) async {
    try {
      final notes = [..._noteStreamController.value];
      final noteIndex = notes.indexWhere((n) => n.id == note.id);

      if (noteIndex != -1) {
        await _db.update(
          noteTable,
          note.toMap(),
          where: 'id = ?',
          whereArgs: [note.id],
        );

        notes[noteIndex] = note;
      } else {
        final newNoteId = await _db.insert(noteTable, note.toMap());

        final newNote = note.copyWith(id: newNoteId);

        notes.add(newNote);
      }

      _noteStreamController.add(notes);
    } catch (e) {
      throw NoteApiException('Failed to save note: $e');
    }
  }
}
