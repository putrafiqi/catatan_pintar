// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$noteOverviewRoute];

RouteBase get $noteOverviewRoute => GoRouteData.$route(
  path: '/notes',
  factory: $NoteOverviewRoute._fromState,
  routes: [
    GoRouteData.$route(path: 'new', factory: $SaveNewNoteRoute._fromState),
    GoRouteData.$route(path: 'search', factory: $SearchNoteRoute._fromState),
    GoRouteData.$route(path: ':id', factory: $SaveExistingNoteRoute._fromState),
  ],
);

mixin $NoteOverviewRoute on GoRouteData {
  static NoteOverviewRoute _fromState(GoRouterState state) =>
      const NoteOverviewRoute();

  @override
  String get location => GoRouteData.$location('/notes');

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

mixin $SaveNewNoteRoute on GoRouteData {
  static SaveNewNoteRoute _fromState(GoRouterState state) => SaveNewNoteRoute(
    folderId: _$convertMapValue(
      'folder-id',
      state.uri.queryParameters,
      int.tryParse,
    ),
  );

  SaveNewNoteRoute get _self => this as SaveNewNoteRoute;

  @override
  String get location => GoRouteData.$location(
    '/notes/new',
    queryParams: {
      if (_self.folderId != null) 'folder-id': _self.folderId!.toString(),
    },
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

mixin $SearchNoteRoute on GoRouteData {
  static SearchNoteRoute _fromState(GoRouterState state) =>
      SearchNoteRoute(query: state.uri.queryParameters['query']);

  SearchNoteRoute get _self => this as SearchNoteRoute;

  @override
  String get location => GoRouteData.$location(
    '/notes/search',
    queryParams: {if (_self.query != null) 'query': _self.query},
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

mixin $SaveExistingNoteRoute on GoRouteData {
  static SaveExistingNoteRoute _fromState(GoRouterState state) =>
      SaveExistingNoteRoute(id: int.parse(state.pathParameters['id']!));

  SaveExistingNoteRoute get _self => this as SaveExistingNoteRoute;

  @override
  String get location => GoRouteData.$location(
    '/notes/${Uri.encodeComponent(_self.id.toString())}',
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

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}
