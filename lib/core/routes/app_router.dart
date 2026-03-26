import 'package:catatan_pintar/folder_overview/folder_overview.dart';
import 'package:catatan_pintar/note_overview/note_overview.dart';
import 'package:catatan_pintar/save_note/save_note.dart';
import 'package:catatan_pintar/search_note/search_note.dart';
import 'package:go_router/go_router.dart';

final class AppRouter {
  const AppRouter._();

  static final router = GoRouter(
    debugLogDiagnostics: true,
    initialLocation: const NoteOverviewRoute().location,
    routes: [
      $noteOverviewRoute,
      $folderOverviewRoute,
      $saveNewNoteRoute,
      $saveExistingNoteRoute,
      $searchNoteRoute,
    ],
  );
}
