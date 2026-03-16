import 'dart:async';

import 'package:local_note_data_source/local_note_data_source.dart'
    hide Note, Folder;
import 'package:rxdart/rxdart.dart';

import 'models/models.dart';
import 'note_repository.dart';

class NoteRepositoryImpl implements NoteRepository {
  NoteRepositoryImpl(this._localDataSource) {
    _init();
  }

  final LocalNoteDataSource _localDataSource;

  late final _noteController = BehaviorSubject.seeded(const <Note>[]);

  late final _folderController = BehaviorSubject.seeded(const <Folder>[]);

  void _init() async {
    final notes = await _localDataSource.getNotes();
    final folders = await _localDataSource.getFolders();

    _noteController.add(
      notes
          .map(
            (e) => Note(
              id: e.id!,
              title: e.title,
              content: e.content,
              folderId: e.folderId,
            ),
          )
          .toList(),
    );

    _folderController.add(
      folders
          .map(
            (e) => Folder(
              id: e.id!,
              name: e.name,
            ),
          )
          .toList(),
    );
  }

  @override
  Stream<List<Note>> getNotes() => _noteController.asBroadcastStream();

  @override
  Stream<List<Folder>> getFolders() => _folderController.asBroadcastStream();

  @override
  Future<void> dispose() async {
    await _noteController.close();
    await _folderController.close();
    await _localDataSource.close();
  }

  @override
  Future<Result<Folder>> deleteFolder(int folderId) async {
    try {
      final deletedFolderId = await _localDataSource.deleteFolder(folderId);

      final deletedFolder = _folderController.value.firstWhere(
        (folder) => folder.id == deletedFolderId,
      );

      final updatedFolders = _folderController.value
          .where((folder) => folder.id != deletedFolderId)
          .toList();

      _folderController.add(updatedFolders);

      return Success(deletedFolder);
    } on LocalNoteDataSourceException catch (e) {
      return Failure(e.message);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<Note>> deleteNote(int noteId) async {
    try {
      final deletedNoteId = await _localDataSource.deleteNote(noteId);

      final deletedNote = _noteController.value.firstWhere(
        (note) => note.id == deletedNoteId,
      );

      final updatedNotes = _noteController.value
          .where((note) => note.id != deletedNoteId)
          .toList();

      _noteController.add(updatedNotes);

      return Success(deletedNote);
    } on LocalNoteDataSourceException catch (e) {
      return Failure(e.message);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<Folder>> updateFolder(int folderId, {String? name}) async {
    try {
      final updatedFolderId = await _localDataSource.updateFolder(
        folderId,
        name: name,
      );

      final updatedFolderRaw = await _localDataSource.getFolder(
        updatedFolderId,
      );

      final updatedFolder = Folder.fromMap(updatedFolderRaw.toMap());

      final updatedFolders = _folderController.value
          .map(
            (folder) => folder.id == updatedFolder.id ? updatedFolder : folder,
          )
          .toList();

      _folderController.add(updatedFolders);

      return Success(updatedFolder);
    } on LocalNoteDataSourceException catch (e) {
      return Failure(e.message);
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
      final updatedNoteId = await _localDataSource.updateNote(
        noteId,
        title: title,
        content: content,
        folderId: folderId,
      );

      final updatedNoteRaw = await _localDataSource.getNote(updatedNoteId);

      final updatedNote = Note.fromMap(updatedNoteRaw.toMap());

      final updatedNotes = _noteController.value
          .map(
            (note) => note.id == updatedNote.id ? updatedNote : note,
          )
          .toList();

      _noteController.add(updatedNotes);

      return Success(updatedNote);
    } on LocalNoteDataSourceException catch (e) {
      return Failure(e.message);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<Note>> getNote(int noteId) async {
    try {
      final noteRaw = await _localDataSource.getNote(noteId);

      final note = Note.fromMap(noteRaw.toMap());

      final updatedNotes = _noteController.value
          .map((n) => n.id == note.id ? note : n)
          .toList();

      _noteController.add(updatedNotes);

      return Success(note);
    } on LocalNoteDataSourceException catch (e) {
      return Failure(e.message);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<Folder>> getFolder(int folderId) async {
    try {
      final folderRaw = await _localDataSource.getFolder(folderId);

      final folder = Folder.fromMap(folderRaw.toMap());

      final updatedFolders = _folderController.value
          .map((f) => f.id == folder.id ? folder : f)
          .toList();

      _folderController.add(updatedFolders);

      return Success(folder);
    } on LocalNoteDataSourceException catch (e) {
      return Failure(e.message);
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
      final newNoteId = await _localDataSource.addNote(
        title,
        content,
        folderId: folderId,
      );

      final newNoteRaw = await _localDataSource.getNote(newNoteId);

      final newNote = Note.fromMap(newNoteRaw.toMap());

      final updatedNotes = List<Note>.from(_noteController.value)..add(newNote);

      _noteController.add(updatedNotes);

      return Success(newNote);
    } on LocalNoteDataSourceException catch (e) {
      return Failure(e.message);
    } catch (e) {
      return Failure(e);
    }
  }

  @override
  Future<Result<Folder>> addFolder(String name) async {
    try {
      final newFolderId = await _localDataSource.addFolder(name);

      final newFolderRaw = await _localDataSource.getFolder(newFolderId);

      final newFolder = Folder.fromMap(newFolderRaw.toMap());

      final updatedFolders = List<Folder>.from(_folderController.value)
        ..add(newFolder);

      _folderController.add(updatedFolders);

      return Success(newFolder);
    } on LocalNoteDataSourceException catch (e) {
      return Failure(e.message);
    } catch (e) {
      return Failure(e);
    }
  }
}
