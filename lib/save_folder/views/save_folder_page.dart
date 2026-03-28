import 'package:catatan_pintar/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:note_repository/note_repository.dart';

import '../bloc/save_folder_bloc.dart';

class SaveFolderPage extends StatelessWidget {
  const SaveFolderPage({super.key, this.id});

  final int? id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SaveFolderBloc(context.read<NoteRepository>())
            ..add(SaveFolderInitialized(id: id)),
      child: MultiBlocListener(
        listeners: [
          BlocListener<SaveFolderBloc, SaveFolderState>(
            listenWhen: (previous, current) =>
                previous.status != current.status &&
                current.status == SaveFolderStatus.failure,
            listener: (context, state) {
              if (state.status == SaveFolderStatus.failure) {
                final l10n = context.l10n;

                context.pop();

                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(
                        state.errorMessage ?? l10n.failureToSaveFolder,
                      ),
                    ),
                  );
              }
            },
          ),
          BlocListener<SaveFolderBloc, SaveFolderState>(
            listenWhen: (previous, current) =>
                previous.status != current.status &&
                current.status == SaveFolderStatus.success,
            listener: (context, state) {
              if (state.status == SaveFolderStatus.success) {
                context.pop();
              }
            },
          ),

          BlocListener<SaveFolderBloc, SaveFolderState>(
            listenWhen: (previous, current) =>
                previous.status != current.status &&
                current.status == SaveFolderStatus.initialFailure,
            listener: (context, state) {
              if (state.status == SaveFolderStatus.initialFailure) {
                context.pop();
              }
            },
          ),
        ],
        child: const _SaveFolderDialogView(),
      ),
    );
  }
}

class _SaveFolderDialogView extends StatelessWidget {
  const _SaveFolderDialogView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog.adaptive(
      title: Text(l10n.titleSaveFolder),
      content: const _NameTextField(),
      actions: [
        TextButton(
          onPressed: () => context.pop(),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => context.read<SaveFolderBloc>().add(
            const SaveFolderSubmitted(),
          ),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

class _NameTextField extends StatefulWidget {
  const _NameTextField();

  @override
  State<_NameTextField> createState() => __NameTextFieldState();
}

class __NameTextFieldState extends State<_NameTextField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController()
      ..text = context.read<SaveFolderBloc>().state.name;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<SaveFolderBloc, SaveFolderState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == SaveFolderStatus.initialSuccess,
      listener: (context, state) {
        if (state.status == SaveFolderStatus.initialSuccess) {
          _controller
            ..text = state.name
            ..selection = TextSelection.fromPosition(
              TextPosition(offset: state.name.length),
            );
        }
      },
      child: TextField(
        key: const Key('save_folder_name_text_field'),
        controller: _controller,
        autofocus: true,
        onChanged: (name) => context.read<SaveFolderBloc>().add(
          SaveFolderNameChanged(name),
        ),
        decoration: InputDecoration(
          hintText: l10n.nameHint,
        ),
      ),
    );
  }
}
