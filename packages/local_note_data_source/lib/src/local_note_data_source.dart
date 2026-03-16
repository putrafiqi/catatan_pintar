import 'models/models.dart';

abstract interface class LocalNoteDataSource {
  const LocalNoteDataSource();

  Future<int> addNote(String title, String content, {int? folderId});

  Future<List<Note>> getNotes();

  Future<Note> getNote(int id);

  Future<int> deleteNote(int id);

  Future<int> updateNote(
    int id, {
    String? title,
    String? content,
    int? folderId,
  });

  Future<int> addFolder(String name);

  Future<List<Folder>> getFolders();

  Future<Folder> getFolder(int id);

  Future<int> deleteFolder(int id);

  Future<int> updateFolder(
    int id, {
    String? name,
  });

  Future<void> close();
}
