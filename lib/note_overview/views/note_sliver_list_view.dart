import 'package:catatan_pintar/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import '../bloc/note_overview_bloc.dart';

class NoteSliverListView extends StatelessWidget {
  const NoteSliverListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteOverviewBloc, NoteOverviewState>(
      builder: (context, state) {
        if (state.status == NoteOverviewStatus.loading) {
          return const NoteListLoader.sliver();
        }

        if (state.filteredNotes.isEmpty) {
          return const EmptyStateView.sliver();
        }

        final filteredNotes = state.filteredNotes;

        return SliverList.separated(
          key: const ValueKey('note_sliver_list'),
          itemCount: filteredNotes.length,
          itemBuilder: (context, index) {
            return NoteItem(
              filteredNotes[index],
              onTap: (note) => SaveExistingNoteRoute(id: note.id).push(context),
              onNoteDeleted: (deletedNote) => context
                  .read<NoteOverviewBloc>()
                  .add(NoteOverviewNoteDeleted(deletedNote.id)),
            );
          },
          separatorBuilder: (context, index) => const Gap(8),
        );
      },
    );
  }
}
