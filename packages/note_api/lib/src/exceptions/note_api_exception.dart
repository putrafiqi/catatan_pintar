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
