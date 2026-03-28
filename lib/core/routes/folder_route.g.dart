// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'folder_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$folderOverviewRoute];

RouteBase get $folderOverviewRoute => GoRouteData.$route(
  path: '/folders',
  factory: $FolderOverviewRoute._fromState,
  routes: [
    GoRouteData.$route(path: 'new', factory: $SaveNewFolderRoute._fromState),
    GoRouteData.$route(
      path: ':id',
      factory: $SaveExistingFolderRoute._fromState,
    ),
  ],
);

mixin $FolderOverviewRoute on GoRouteData {
  static FolderOverviewRoute _fromState(GoRouterState state) =>
      const FolderOverviewRoute();

  @override
  String get location => GoRouteData.$location('/folders');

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

mixin $SaveNewFolderRoute on GoRouteData {
  static SaveNewFolderRoute _fromState(GoRouterState state) =>
      const SaveNewFolderRoute();

  @override
  String get location => GoRouteData.$location('/folders/new');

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

mixin $SaveExistingFolderRoute on GoRouteData {
  static SaveExistingFolderRoute _fromState(GoRouterState state) =>
      SaveExistingFolderRoute(id: int.parse(state.pathParameters['id']!));

  SaveExistingFolderRoute get _self => this as SaveExistingFolderRoute;

  @override
  String get location => GoRouteData.$location(
    '/folders/${Uri.encodeComponent(_self.id.toString())}',
  );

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
