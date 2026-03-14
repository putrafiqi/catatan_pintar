import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_api/note_api.dart';
import 'package:note_repository/note_repository.dart';

import '../bloc/save_note_bloc.dart';

class SaveNotePage extends StatelessWidget {
  const SaveNotePage({super.key, this.initialNote, this.folderId})
    : assert(
        initialNote == null || folderId == null,
        'initial note is not empty, folder id must be null',
      );

  final Note? initialNote;
  final int? folderId;

  static Route<void> route({Note? initialNote, int? folderId}) {
    debugPrint('initial note: ${initialNote.toString()}');
    debugPrint('folder id: ${folderId.toString()}');
    return MaterialPageRoute<void>(
      builder: (_) =>
          SaveNotePage(initialNote: initialNote, folderId: folderId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SaveNoteBloc(
        context.read<NoteRepository>(),
        initialNote: initialNote,
        folderId: folderId,
      ),
      child: _SaveNoteView(),
    );
  }
}

class _SaveNoteView extends StatelessWidget {
  const _SaveNoteView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () =>
                context.read<SaveNoteBloc>().add(const SaveNoteSaved()),
            icon: const Icon(Icons.save),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: TextEditingController(
                  text: context.read<SaveNoteBloc>().state.note.title,
                ),
                onChanged: (value) => context.read<SaveNoteBloc>().add(
                  SaveNoteTitleChanged(value),
                ),
                decoration: const InputDecoration(
                  hintText: 'Judul',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
              ),
              TextField(
                controller: TextEditingController(
                  text: context.read<SaveNoteBloc>().state.note.content,
                ),
                onChanged: (value) => context.read<SaveNoteBloc>().add(
                  SaveNoteContentChanged(value),
                ),
                decoration: const InputDecoration(
                  hintText: 'Isi catatan',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
                maxLines: null,
                keyboardType: TextInputType.multiline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
