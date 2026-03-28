import 'package:catatan_pintar/note_overview/note_overview.dart';
import 'package:catatan_pintar/save_note/save_note.dart';
import 'package:catatan_pintar/search_note/search_note.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

part 'note_route.g.dart';

@TypedGoRoute<NoteOverviewRoute>(
  path: '/notes',
  routes: [
    TypedGoRoute<SaveNewNoteRoute>(path: 'new'),
    TypedGoRoute<SearchNoteRoute>(path: 'search'),
    TypedGoRoute<SaveExistingNoteRoute>(path: ':id'),
  ],
)
final class NoteOverviewRoute extends GoRouteData with $NoteOverviewRoute {
  const NoteOverviewRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const NoteOverviewPage();
  }
}

final class SaveNewNoteRoute extends GoRouteData with $SaveNewNoteRoute {
  const SaveNewNoteRoute({this.folderId});

  final int? folderId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return SaveNotePage(folderId: folderId);
  }
}

final class SaveExistingNoteRoute extends GoRouteData
    with $SaveExistingNoteRoute {
  const SaveExistingNoteRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return SaveNotePage(initialNoteId: id);
  }
}

final class SearchNoteRoute extends GoRouteData with $SearchNoteRoute {
  const SearchNoteRoute({this.query});

  final String? query;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return SearchNotePage(
      query: query,
    );
  }
}
