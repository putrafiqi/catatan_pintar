import 'models/models.dart';

abstract interface class NoteRepository {
  const NoteRepository();

  Stream<List<Note>> getNotes();

  Future<Result<Note>> getNote(int id);

  Future<Result<Note>> addNote(String title, String content, {int? folderId});

  Future<Result<Note>> updateNote(
    int id, {
    String? title,
    String? content,
    int? folderId,
  });

  Future<Result<Note>> deleteNote(int id);

  Stream<List<Folder>> getFolders();

  Future<Result<Folder>> getFolder(int id);

  Future<Result<Folder>> addFolder(String name);

  Future<Result<Folder>> updateFolder(int id, {String? name});

  Future<Result<Folder>> deleteFolder(int id);

  Future<void> dispose();
}
