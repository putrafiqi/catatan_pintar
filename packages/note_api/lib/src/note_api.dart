import 'models/models.dart';

/// {@template note_api}
///  The interface and models for an API that provides access to notes.
/// {@endtemplate}
abstract interface class NoteApi {
  /// {@macro note_api}
  const NoteApi();

  /// Stream of [Note] which will emit the current list of notes whenever
  Stream<List<Note>> getNotes();

  /// Saves a [Note] to the database.
  Future<void> saveNote(Note note);

  /// Deletes a [Note] from the database.
  Future<void> deleteNote(int noteId);

  Stream<List<Folder>> getFolders();

  /// Saves a [Folder] to the database.
  Future<void> saveFolder(Folder folder);

  /// Deletes a [Folder] from the database.
  Future<void> deleteFolder(int folderId);

  /// Closes the API and releases any resources.
  Future<void> close();
}

/// Exceptions from the NoteApi
class NoteApiException implements Exception {
  final String message;
  const NoteApiException(this.message);
}

/// Thrown when a note is not found.
class NoteNotFoundException extends NoteApiException {
  const NoteNotFoundException() : super('Note not found');
}

/// Thrown when a folder is not found.
class FolderNotFoundException extends NoteApiException {
  const FolderNotFoundException() : super('Folder not found');
}
