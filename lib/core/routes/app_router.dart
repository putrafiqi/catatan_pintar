import 'package:catatan_pintar/folder_overview/folder_overview.dart';
import 'package:catatan_pintar/note_overview/note_overview.dart';
import 'package:go_router/go_router.dart';

final class AppRouter {
  const AppRouter._();

  static final router = GoRouter(
    initialLocation: const NoteOverviewRoute().location,
    routes: [
      $noteOverviewRoute,
      $folderOverviewRoute,
    ],
  );
}
