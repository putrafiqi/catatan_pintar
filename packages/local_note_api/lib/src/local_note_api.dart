import 'dart:async';

import 'package:core_local_database/core_local_database.dart';
import 'package:note_api/note_api.dart';

import 'constants/constants.dart';

/// {@template local_note_api}
/// A Flutter package to manage local notes using SQLite database.
/// {@endtemplate}
class LocalNoteApi implements NoteApi {
  /// {@macro local_note_api}
  LocalNoteApi();

  final _dbHelper = CoreLocalDatabase.instance;

  @override
  Future<void> close() async {
    await _dbHelper.close();
  }

  @override
  Future<int> deleteFolder(int folderId) async {
    try {
      final db = await _dbHelper.database;

      final deletedRows = await db.delete(
        NoteDbConstants.folderTableName,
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
      final db = await _dbHelper.database;

      final deletedRows = await db.delete(
        NoteDbConstants.noteTableName,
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
      final db = await _dbHelper.database;

      final folders = await db.query(NoteDbConstants.folderTableName);

      return folders.map(Folder.fromMap).toList();
    } catch (e) {
      throw NoteApiException('Failed to get folders.');
    }
  }

  @override
  Future<List<Note>> getNotes() async {
    try {
      final db = await _dbHelper.database;

      final notes = await db.query(NoteDbConstants.noteTableName);

      return notes.map(Note.fromMap).toList();
    } catch (e) {
      throw NoteApiException('Failed to get notes.');
    }
  }

  @override
  Future<Folder> addFolder(String name) async {
    try {
      final db = await _dbHelper.database;

      final newFolderId = await db.insert(NoteDbConstants.folderTableName, {
        'name': name,
      });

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
      final db = await _dbHelper.database;

      final newNoteId = await db.insert(NoteDbConstants.noteTableName, {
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
      final db = await _dbHelper.database;

      final folders = await db.query(
        NoteDbConstants.folderTableName,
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
      final db = await _dbHelper.database;

      final notes = await db.query(
        NoteDbConstants.noteTableName,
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
      final db = await _dbHelper.database;

      final updatedRows = await db.update(
        NoteDbConstants.folderTableName,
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
      final db = await _dbHelper.database;

      final updatedRows = await db.update(
        NoteDbConstants.noteTableName,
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
