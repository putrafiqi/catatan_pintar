import 'package:go_router/go_router.dart';

import 'folder_route.dart';
import 'note_route.dart';

final class AppRouter {
  const AppRouter._();

  static final router = GoRouter(
    debugLogDiagnostics: true,
    initialLocation: const NoteOverviewRoute().location,
    routes: [$noteOverviewRoute, $folderOverviewRoute],
  );
}
