import 'package:catatan_pintar/core/core.dart';
import 'package:catatan_pintar/note_overview/note_overview.dart'
    show NoteListTile;
import 'package:catatan_pintar/save_note/save_note.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:note_repository/note_repository.dart';

import '../bloc/search_note_bloc.dart';

class SearchNoteField extends StatelessWidget {
  const SearchNoteField({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    final l10n = context.l10n;

    return BlocProvider(
      create: (context) => SearchNoteBloc(context.read<NoteRepository>()),
      child: Builder(
        builder: (context) {
          return InkWell(
            onTap: () async {
              final selectedNote = await showSearch<Note?>(
                context: context,
                delegate: _SearchNoteDelegate(
                  context.read<SearchNoteBloc>(),
                  searchFieldHint: l10n.searchNoteHint,
                  searchFieldStyle: textTheme.labelLarge,
                ),
              );

              if (!context.mounted) return;

              if (selectedNote != null) {
                Navigator.push(
                  context,
                  SaveNotePage.route(initialNote: selectedNote),
                );
              }
            },
            child: TextField(
              enabled: false,
              decoration: InputDecoration(
                hintText: l10n.searchNoteHint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                prefixIcon: const Icon(Icons.search),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SearchNoteDelegate extends SearchDelegate<Note?> {
  _SearchNoteDelegate(
    this._bloc, {
    String? searchFieldHint,
    super.searchFieldStyle,
  }) : super(searchFieldLabel: searchFieldHint);

  final SearchNoteBloc _bloc;

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
          _bloc.add(SearchNoteQueryChanged(query));
        },
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        query = '';
        _bloc.add(SearchNoteQueryChanged(query));
        close(context, null);
      },
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    _bloc.add(SearchNoteQueryChanged(query));
    return _buildSearchResult();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    _bloc.add(SearchNoteQueryChanged(query));
    return _buildSearchResult();
  }

  Widget _buildSearchResult() {
    return BlocBuilder<SearchNoteBloc, SearchNoteState>(
      bloc: _bloc,
      builder: (context, state) {
        return switch (state) {
          SearchNoteLoading() => const Center(
            child: CircularProgressIndicator(),
          ),
          SearchNoteSuccess(:final notes) when notes.isEmpty => Center(
            child: Image.asset('assets/images/empty_state.png', width: 200),
          ),
          SearchNoteSuccess(:final notes) => ListView.separated(
            itemCount: notes.length,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemBuilder: (context, index) {
              final note = notes[index];
              return NoteListTile(
                note,
                onTap: () {
                  close(context, note);
                },
                isDismissible: false,
              );
            },
            separatorBuilder: (context, index) => const Gap(8),
          ),
          _ => const SizedBox.shrink(),
        };
      },
    );
  }
}
