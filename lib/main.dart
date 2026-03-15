import 'package:catatan_pintar/app/app.dart';
import 'package:core_local_database/core_local_database.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:local_note_api/local_note_api.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  GoogleFonts.config.allowRuntimeFetching = false;

  final dbHelper = CoreLocalDatabase.instance;
  dbHelper.registerTable(
    createQuery: NoteDbConstants.noteTableCreationQuery,
    tableName: NoteDbConstants.noteTableName,
  );

  dbHelper.registerTable(
    createQuery: NoteDbConstants.folderTableCreationQuery,
    tableName: NoteDbConstants.folderTableName,
  );

  await dbHelper.database;

  runApp(const App());
}
