import 'package:catatan_pintar/save_note/save_note.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/note_overview_bloc.dart';

class SliverListNote extends StatelessWidget {
  const SliverListNote({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteOverviewBloc, NoteOverviewState>(
      builder: (context, state) {
        if (state.status == NoteOverviewStatus.loading) {
          return const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state.status == NoteOverviewStatus.success &&
            state.filteredNotes.isEmpty) {
          return const SliverFillRemaining(
            child: Center(child: Text('Belum ada note')),
          );
        }
        return SliverList.builder(
          itemBuilder: (context, index) {
            final note = state.filteredNotes[index];
            debugPrint('Building note: ${note.title} (ID: ${note.id})');
            return ListTile(
              key: ValueKey(note.id),
              title: Text(note.title),
              subtitle: note.content.isNotEmpty ? Text(note.content) : null,
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  context.read<NoteOverviewBloc>().add(
                    NoteOverviewNoteDeleted(note.id!),
                  );
                },
              ),
              onTap: () {
                Navigator.push(
                  context,
                  SaveNotePage.route(initialNote: note),
                );
              },
            );
          },

          itemCount: state.filteredNotes.length,
        );
      },
    );
  }
}
