import 'package:catatan_pintar/note_overview/note_overview.dart';
import 'package:catatan_pintar/save_note/save_note.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:note_repository/note_repository.dart';

import '../bloc/search_note_bloc.dart';
import '../widgets/widgets.dart';

part 'search_note_page.g.dart';

@TypedGoRoute<SearchNoteRoute>(path: '/search')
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

class SearchNotePage extends StatelessWidget {
  const SearchNotePage({super.key, String? query}) : _query = query;

  final String? _query;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SearchNoteBloc(context.read<NoteRepository>(), query: _query)
            ..add(const SearchNoteSubscriptionRequested()),
      child: const _SearchNoteView(),
    );
  }
}

class _SearchNoteView extends StatelessWidget {
  const _SearchNoteView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: BlocSelector<SearchNoteBloc, SearchNoteState, String>(
          selector: (state) {
            return state.query;
          },
          builder: (context, query) {
            return SearchNoteField(
              key: Key('search_note_field_$query'),
              enabled: true,
              initialValue: query,
              onChanged: (value) => context.read<SearchNoteBloc>().add(
                SearchNoteQueryChanged(value),
              ),
              prefixIcon: IconButton(
                onPressed: () {
                  context.pop();
                },
                icon: Icon(LucideIcons.arrowLeft),
              ),
              suffixIcon: IconButton(
                onPressed: () {
                  context.read<SearchNoteBloc>().add(
                    const SearchNoteQueryChanged(''),
                  );
                },
                icon: Icon(LucideIcons.x),
              ),
            );
          },
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<SearchNoteBloc, SearchNoteState>(
          builder: (context, state) {
            if (state.status == SearchNoteStatus.loading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state.notes.isEmpty) {
              return Center(
                child: Image.asset('assets/images/empty_state.png', width: 200),
              );
            }
            return ListView.separated(
              padding: EdgeInsets.only(left: 16, right: 16, top: 16),
              itemCount: state.notes.length,
              separatorBuilder: (context, index) => const Gap(8),
              itemBuilder: (context, index) => NoteListTile(
                state.notes[index],
                onTap: () {
                  SaveExistingNoteRoute(
                    id: state.notes[index].id,
                  ).pushReplacement(context);
                },
                isDismissible: false,
              ),
            );
          },
        ),
      ),
    );
  }
}
