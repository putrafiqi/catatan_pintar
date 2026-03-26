// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_note_page.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$searchNoteRoute];

RouteBase get $searchNoteRoute =>
    GoRouteData.$route(path: '/search', factory: $SearchNoteRoute._fromState);

mixin $SearchNoteRoute on GoRouteData {
  static SearchNoteRoute _fromState(GoRouterState state) =>
      SearchNoteRoute(query: state.uri.queryParameters['query'] ?? '');

  SearchNoteRoute get _self => this as SearchNoteRoute;

  @override
  String get location => GoRouteData.$location(
    '/search',
    queryParams: {if (_self.query != '') 'query': _self.query},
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
