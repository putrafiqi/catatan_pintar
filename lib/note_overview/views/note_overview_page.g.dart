// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_overview_page.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$noteOverviewRoute];

RouteBase get $noteOverviewRoute =>
    GoRouteData.$route(path: '/', factory: $NoteOverviewRoute._fromState);

mixin $NoteOverviewRoute on GoRouteData {
  static NoteOverviewRoute _fromState(GoRouterState state) =>
      const NoteOverviewRoute();

  @override
  String get location => GoRouteData.$location('/');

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
