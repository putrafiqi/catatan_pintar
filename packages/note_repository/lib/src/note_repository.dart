import 'package:note_api/note_api.dart';

class NoteRepository {
  final NoteApi _noteApi;

  const NoteRepository({
    required NoteApi noteApi,
  }) : _noteApi = noteApi;

  Stream<List<Note>> getNotes() => _noteApi.getNotes();

  Stream<List<Folder>> getFolders() => _noteApi.getFolders();

  Future<void> dispose() {
    return _noteApi.close();
  }

  Future<void> deleteFolder(int folderId) async =>
      _noteApi.deleteFolder(folderId);

  Future<void> deleteNote(int noteId) async => _noteApi.deleteNote(noteId);

  Future<void> saveFolder(Folder folder) async => _noteApi.saveFolder(folder);

  Future<void> saveNote(Note note) async => _noteApi.saveNote(note);
}
