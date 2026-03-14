import 'package:catatan_pintar/save_folder/save_folder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_api/note_api.dart';
import 'package:note_repository/note_repository.dart';

class SaveFolderDialog extends StatelessWidget {
  const SaveFolderDialog({super.key, required this.initialFolder});

  final Folder initialFolder;

  static Future<void> show(
    BuildContext context, {
    required Folder initialFolder,
  }) {
    return showDialog(
      context: context,
      builder: (context) => SaveFolderDialog(initialFolder: initialFolder),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SaveFolderBloc(
        context.read<NoteRepository>(),
        initialFolder: initialFolder,
      ),
      child: const _SaveFolderView(),
    );
  }
}

class _SaveFolderView extends StatelessWidget {
  const _SaveFolderView();

  @override
  Widget build(BuildContext context) {
    return AlertDialog.adaptive(
      title: const Text('Simpan Folder'),
      content: BlocBuilder<SaveFolderBloc, SaveFolderState>(
        builder: (context, state) {
          return TextField(
            onChanged: (value) => context.read<SaveFolderBloc>().add(
              SaveFolderTitleChanged(value),
            ),
            controller: TextEditingController(text: state.folder.title),
            decoration: const InputDecoration(
              labelText: 'Nama Folder',
            ),
          );
        },
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: () {
            context.read<SaveFolderBloc>().add(const SaveFolderSubmitted());
            Navigator.pop(context);
          },
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
