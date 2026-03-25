// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'folder_overview_page.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$folderOverviewRoute];

RouteBase get $folderOverviewRoute => GoRouteData.$route(
  path: '/folder',
  factory: $FolderOverviewRoute._fromState,
);

mixin $FolderOverviewRoute on GoRouteData {
  static FolderOverviewRoute _fromState(GoRouterState state) =>
      const FolderOverviewRoute();

  @override
  String get location => GoRouteData.$location('/folder');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
