import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_api/note_api.dart';
import 'package:note_repository/note_repository.dart';

import '../bloc/save_note_bloc.dart';

class SaveNotePage extends StatelessWidget {
  const SaveNotePage({super.key, this.initialNote, this.folderId})
    : assert(
        folderId == null || initialNote == null,
        'folderId provided, intialNote must be null',
      );

  final Note? initialNote;
  final int? folderId;

  static Route<void> route({Note? initialNote, int? folderId}) {
    return MaterialPageRoute<void>(
      builder: (_) =>
          SaveNotePage(initialNote: initialNote, folderId: folderId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SaveNoteBloc(
        context.read<INoteRepository>(),
        initialNote: initialNote,
        folderId: folderId,
      ),
      child: MultiBlocListener(
        listeners: [
          BlocListener<SaveNoteBloc, SaveNoteState>(
            listenWhen: (previous, current) =>
                previous.status != current.status &&
                current.status == SaveNoteStatus.success,
            listener: (context, state) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(
                    content: Text('Catatan berhasil disimpan'),
                  ),
                );
            },
          ),
          BlocListener<SaveNoteBloc, SaveNoteState>(
            listenWhen: (previous, current) =>
                previous.status != current.status &&
                current.status == SaveNoteStatus.failure,
            listener: (context, state) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(
                      state.errorMessage ?? 'Gagal menyimpan catatan',
                    ),
                  ),
                );
            },
          ),
        ],
        child: _SaveNoteView(),
      ),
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
                  text: context.read<SaveNoteBloc>().state.title,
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
                  text: context.read<SaveNoteBloc>().state.content,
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
