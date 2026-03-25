// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_note_page.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$saveNewNoteRoute, $saveExistingNoteRoute];

RouteBase get $saveNewNoteRoute => GoRouteData.$route(
  path: '/note/new',
  factory: $SaveNewNoteRoute._fromState,
);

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
    '/note/new',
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

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}

RouteBase get $saveExistingNoteRoute => GoRouteData.$route(
  path: '/note/:id',
  factory: $SaveExistingNoteRoute._fromState,
);

mixin $SaveExistingNoteRoute on GoRouteData {
  static SaveExistingNoteRoute _fromState(GoRouterState state) =>
      SaveExistingNoteRoute(id: int.parse(state.pathParameters['id']!));

  SaveExistingNoteRoute get _self => this as SaveExistingNoteRoute;

  @override
  String get location => GoRouteData.$location(
    '/note/${Uri.encodeComponent(_self.id.toString())}',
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
