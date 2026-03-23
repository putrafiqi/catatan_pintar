import 'package:catatan_pintar/core/core.dart';
import 'package:catatan_pintar/save_folder/save_folder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_repository/note_repository.dart';

class SaveFolderDialog extends StatelessWidget {
  const SaveFolderDialog._({this.initialFolder});

  final Folder? initialFolder;

  static Future<void> show(
    BuildContext context, {
    Folder? initialFolder,
  }) {
    return showDialog(
      context: context,
      builder: (context) => SaveFolderDialog._(initialFolder: initialFolder),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SaveFolderBloc(
        context.read<NoteRepository>(),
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
              final l10n = context.l10n;
              Navigator.pop(context);
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(
                      state.errorMessage ?? l10n.failureToSaveFolder,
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
    final l10n = context.l10n;
    return AlertDialog.adaptive(
      title: Text(l10n.titleSaveFolder),
      content: const _NameTextFormField(),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () {
            context.read<SaveFolderBloc>().add(const SaveFolderSubmitted());
          },
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

class _NameTextFormField extends StatelessWidget {
  const _NameTextFormField();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TextFormField(
      initialValue: context.read<SaveFolderBloc>().state.name,
      onChanged: (value) => context.read<SaveFolderBloc>().add(
        SaveFolderNameChanged(value),
      ),
      decoration: InputDecoration(
        hintText: l10n.nameHint,
      ),
    );
  }
}
