import 'package:catatan_pintar/save_note/views/views.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/note_overview_bloc.dart';
import 'note_list_tile.dart';
import 'sliver_list_note_loader.dart';

class SliverListNote extends StatelessWidget {
  const SliverListNote({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteOverviewBloc, NoteOverviewState>(
      builder: (context, state) {
        if (state.status == NoteOverviewStatus.loading) {
          return const SliverListNoteLoader();
        }

        if (state.status == NoteOverviewStatus.success &&
            state.filteredNotes.isEmpty) {
          return const SliverFillRemaining(
            child: Center(child: Text('Belum ada note')),
          );
        }
        return SliverList.separated(
          itemBuilder: (context, index) {
            final note = state.filteredNotes[index];
            return NoteListTile(
              note,
              onTap: () {
                Navigator.push(context, SaveNotePage.route(initialNote: note));
              },
              onDismissed: (_) {
                if (note.id != null) {
                  context.read<NoteOverviewBloc>().add(
                    NoteOverviewNoteDeleted(note.id!),
                  );
                }
              },
            );
          },
          itemCount: state.filteredNotes.length,
          separatorBuilder: (context, index) => const SizedBox(height: 8),
        );
      },
    );
  }
}
