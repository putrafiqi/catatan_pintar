import 'package:catatan_pintar/folder_overview/folder_overview.dart';
import 'package:catatan_pintar/save_folder/save_folder.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

part 'folder_route.g.dart';

@TypedGoRoute<FolderOverviewRoute>(
  path: '/folders',
  routes: [
    TypedGoRoute<SaveNewFolderRoute>(path: 'new'),
    TypedGoRoute<SaveExistingFolderRoute>(path: ':id'),
  ],
)
final class FolderOverviewRoute extends GoRouteData with $FolderOverviewRoute {
  const FolderOverviewRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const FolderOverviewPage();
  }
}

final class SaveNewFolderRoute extends GoRouteData with $SaveNewFolderRoute {
  const SaveNewFolderRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return CustomTransitionPage(
      key: state.pageKey,
      opaque: false,
      barrierDismissible: true,
      barrierColor: Colors.black54,
      child: const SaveFolderPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          FadeTransition(
            opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
            child: ScaleTransition(
              scale: CurveTween(curve: Curves.easeOutBack).animate(animation),
              child: child,
            ),
          ),
    );
  }
}

final class SaveExistingFolderRoute extends GoRouteData
    with $SaveExistingFolderRoute {
  const SaveExistingFolderRoute({required this.id});

  final int id;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return CustomTransitionPage(
      key: state.pageKey,
      opaque: false,
      barrierDismissible: true,
      barrierColor: Colors.black54,
      child: SaveFolderPage(id: id),
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          FadeTransition(
            opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
            child: ScaleTransition(
              scale: CurveTween(curve: Curves.easeOutBack).animate(animation),
              child: child,
            ),
          ),
    );
  }
}
