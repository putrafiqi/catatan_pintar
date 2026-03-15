import 'dart:async';

import 'package:note_api/note_api.dart';
import 'package:rxdart/rxdart.dart';

import 'models/models.dart';

abstract interface class INoteRepository {
  Stream<List<Note>> getNotes();

  Stream<List<Folder>> getFolders();

  Future<Result<void>> deleteFolder(int folderId);

  Future<Result<void>> deleteNote(int noteId);

  Future<Result<Folder>> updateFolder(int folderId, {String? name});

  Future<Result<Note>> updateNote(
    int noteId, {
    String? title,
    String? content,
    int? folderId,
  });

  Future<Result<Note>> getNote(int noteId);

  Future<Result<Folder>> getFolder(int folderId);

  Future<Result<Note>> addNote(String title, String content, {int? folderId});

  Future<Result<Folder>> addFolder(String name);

  Future<void> dispose();
}

class NoteRepository implements INoteRepository {
  NoteRepository(this._noteApi) {
    _init();
  }

  final NoteApi _noteApi;

  late final _noteController = BehaviorSubject.seeded(const <Note>[]);

  late final _folderController = BehaviorSubject.seeded(const <Folder>[]);

  void _init() async {
    final notes = await _noteApi.getNotes();
    final folders = await _noteApi.getFolders();
    _noteController.add(notes);
    _folderController.add(folders);
  }

  @override
  Stream<List<Note>> getNotes() => _noteController.asBroadcastStream();

  @override
  Stream<List<Folder>> getFolders() => _folderController.asBroadcastStream();

  @override
  Future<void> dispose() async {
    await _noteController.close();
    await _folderController.close();
    await _noteApi.close();
  }

  @override
  Future<Result<void>> deleteFolder(int folderId) async {
    try {
      final deletedFolderId = await _noteApi.deleteFolder(folderId);

      final updatedFolders = _folderController.value
          .where((folder) => folder.id != deletedFolderId)
          .toList();

      _folderController.add(updatedFolders);
      return const Success(null);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<void>> deleteNote(int noteId) async {
    try {
      final deletedNoteId = await _noteApi.deleteNote(noteId);

      final updatedNotes = _noteController.value
          .where((note) => note.id != deletedNoteId)
          .toList();

      _noteController.add(updatedNotes);
      return const Success(null);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<Folder>> updateFolder(int folderId, {String? name}) async {
    try {
      final updatedFolder = await _noteApi.updateFolder(folderId, name: name);

      final updatedFolders = _folderController.value
          .map(
            (folder) => folder.id == updatedFolder.id ? updatedFolder : folder,
          )
          .toList();

      _folderController.add(updatedFolders);
      return Success(updatedFolder);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<Note>> updateNote(
    int noteId, {
    String? title,
    String? content,
    int? folderId,
  }) async {
    try {
      final updatedNote = await _noteApi.updateNote(
        noteId,
        title: title,
        content: content,
        folderId: folderId,
      );

      final updatedNotes = _noteController.value
          .map((note) => note.id == updatedNote.id ? updatedNote : note)
          .toList();

      _noteController.add(updatedNotes);
      return Success(updatedNote);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<Note>> getNote(int noteId) async {
    try {
      final note = await _noteApi.getNote(noteId);

      final updatedNotes = _noteController.value
          .map((n) => n.id == note.id ? note : n)
          .toList();

      _noteController.add(updatedNotes);

      return Success(note);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<Folder>> getFolder(int folderId) async {
    try {
      final folder = await _noteApi.getFolder(folderId);

      final updatedFolders = _folderController.value
          .map((f) => f.id == folder.id ? folder : f)
          .toList();

      _folderController.add(updatedFolders);

      return Success(folder);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<Note>> addNote(
    String title,
    String content, {
    int? folderId,
  }) async {
    try {
      final newNote = await _noteApi.addNote(
        title,
        content,
        folderId: folderId,
      );

      final updatedNotes = List<Note>.from(_noteController.value)..add(newNote);

      _noteController.add(updatedNotes);
      return Success(newNote);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<Folder>> addFolder(String name) async {
    try {
      final newFolder = await _noteApi.addFolder(name);

      final updatedFolders = List<Folder>.from(_folderController.value)
        ..add(newFolder);

      _folderController.add(updatedFolders);
      return Success(newFolder);
    } catch (e) {
      return Failure(e);
    }
  }
}
