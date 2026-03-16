abstract final class SqfliteLocalNoteDataSourceConstant {
  static const String databaseName = 'local_note_database.db';

  static const int databaseVersion = 1;

  static const String noteTable = 'notes';
  static const String folderTable = 'folders';

  static const String noteIdColumn = 'id';
  static const String noteTitleColumn = 'title';
  static const String noteContentColumn = 'content';
  static const String noteFolderIdColumn = 'folder_id';

  static const String folderIdColumn = 'id';
  static const String folderNameColumn = 'name';

  static const String createNoteTableQuery =
      '''
    CREATE TABLE IF NOT EXISTS $noteTable (
      $noteIdColumn INTEGER PRIMARY KEY AUTOINCREMENT,
      $noteTitleColumn TEXT NOT NULL,
      $noteContentColumn TEXT NOT NULL,
      $noteFolderIdColumn INTEGER,
      FOREIGN KEY ($noteFolderIdColumn) REFERENCES $folderTable($folderIdColumn) ON DELETE SET NULL
    )
  ''';

  static const String createFolderTableQuery =
      '''
    CREATE TABLE IF NOT EXISTS $folderTable (
      $folderIdColumn INTEGER PRIMARY KEY AUTOINCREMENT,
      $folderNameColumn TEXT NOT NULL
    )
  ''';
}
