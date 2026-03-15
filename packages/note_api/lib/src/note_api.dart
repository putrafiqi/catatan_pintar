import 'models/models.dart';

/// {@template note_api}
///  The interface and models for an API that provides access to notes.
/// {@endtemplate}
abstract interface class NoteApi {
  /// {@macro note_api}
  const NoteApi();

  /// Fetches all [Note]s from the database.
  Future<List<Note>> getNotes();

  /// Fetches a [Note] by its ID from the database.
  Future<Note> getNote(int noteId);

  /// Adds a new [Note] to the database. Returns the newly created [Note] with its assigned ID.
  Future<Note> addNote(
    String title,
    String content, {
    int? folderId,
  });

  /// Updates an existing [Note] in the database. Returns the updated [Note].
  Future<Note> updateNote(
    int noteId, {
    int? folderId,
    String? title,
    String? content,
  });

  /// Deletes a [Note] from the database. Returns the ID of the deleted [Note].
  Future<int> deleteNote(int noteId);

  /// Fetches all [Folder]s from the database.
  Future<List<Folder>> getFolders();

  /// Fetches a [Folder] by its ID from the database.
  Future<Folder> getFolder(int folderId);

  /// Updates a [Folder] in the database. Returns the updated [Folder].
  Future<Folder> updateFolder(
    int folderId, {
    String? name,
  });

  /// Adds a new [Folder] to the database. Returns the newly created [Folder] with its assigned ID.
  Future<Folder> addFolder(String name);

  /// Deletes a [Folder] from the database. Returns the ID of the deleted [Folder].
  Future<int> deleteFolder(int folderId);

  /// Closes the API and releases any resources.
  Future<void> close();
}
