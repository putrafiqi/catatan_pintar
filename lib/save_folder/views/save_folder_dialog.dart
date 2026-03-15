import 'package:catatan_pintar/save_folder/save_folder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_api/note_api.dart';
import 'package:note_repository/note_repository.dart';

class SaveFolderDialog extends StatelessWidget {
  const SaveFolderDialog({super.key, this.initialFolder});

  final Folder? initialFolder;

  static Future<void> show(
    BuildContext context, {
    Folder? initialFolder,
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
        context.read<INoteRepository>(),
        initialFolder: initialFolder,
      ),
      child: MultiBlocListener(
        listeners: [
          BlocListener<SaveFolderBloc, SaveFolderState>(
            listenWhen: (previous, current) =>
                previous.status != current.status &&
                current.status == SaveFolderStatus.success,
            listener: (context, state) {
              Navigator.pop(context);
            },
          ),
          BlocListener<SaveFolderBloc, SaveFolderState>(
            listenWhen: (previous, current) =>
                previous.status != current.status &&
                current.status == SaveFolderStatus.failure,
            listener: (context, state) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(
                      state.errorMessage ?? 'Failed to save folder',
                    ),
                  ),
                );
            },
          ),
        ],
        child: const _SaveFolderView(),
      ),
    );
  }
}

class _SaveFolderView extends StatelessWidget {
  const _SaveFolderView();

  @override
  Widget build(BuildContext context) {
    return AlertDialog.adaptive(
      title: const Text('Simpan Folder'),
      content: TextField(
        onChanged: (value) => context.read<SaveFolderBloc>().add(
          SaveFolderNameChanged(value),
        ),
        controller: TextEditingController(
          text: context.read<SaveFolderBloc>().state.name,
        ),
        decoration: const InputDecoration(
          labelText: 'Nama Folder',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: () {
            context.read<SaveFolderBloc>().add(const SaveFolderSubmitted());
          },
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
