abstract final class NoteDbConstants {
  static const String folderTableName = 'folders';
  static const String noteTableName = 'notes';

  static const String folderTableCreationQuery =
      '''
    CREATE TABLE IF NOT EXISTS $folderTableName (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL
    )
  ''';

  static const String noteTableCreationQuery =
      '''
    CREATE TABLE IF NOT EXISTS $noteTableName (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      folder_id INTEGER REFERENCES $folderTableName(id) ON DELETE SET NULL,
      title TEXT NOT NULL,
      content TEXT NOT NULL
    )
  ''';
}
