import 'package:catatan_pintar/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:note_repository/note_repository.dart';

import '../bloc/save_note_bloc.dart';

part 'save_note_page.g.dart';

@TypedGoRoute<SaveNewNoteRoute>(
  path: '/note/new',
)
final class SaveNewNoteRoute extends GoRouteData with $SaveNewNoteRoute {
  const SaveNewNoteRoute({this.folderId});

  final int? folderId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return SaveNotePage(folderId: folderId);
  }
}

@TypedGoRoute<SaveExistingNoteRoute>(
  path: '/note/:id',
)
final class SaveExistingNoteRoute extends GoRouteData
    with $SaveExistingNoteRoute {
  const SaveExistingNoteRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return SaveNotePage(initialNoteId: id);
  }
}

class SaveNotePage extends StatelessWidget {
  const SaveNotePage({super.key, this.initialNoteId, this.folderId});

  final int? initialNoteId;
  final int? folderId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      lazy: false,
      create: (context) =>
          SaveNoteBloc(
            context.read<NoteRepository>(),
          )..add(
            SaveNoteInitialized(
              initialNoteId: initialNoteId,
              folderId: folderId,
            ),
          ),
      child: BlocListener<SaveNoteBloc, SaveNoteState>(
        listenWhen: (previous, current) =>
            previous.status != current.status &&
            current.status == SaveNoteStatus.failure,
        listener: (context, state) {
          final l10n = context.l10n;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  state.errorMessage ?? l10n.failureToSaveNote,
                ),
              ),
            );
        },
        child: const _SaveNoteView(),
      ),
    );
  }
}

class _SaveNoteView extends StatefulWidget {
  const _SaveNoteView();

  @override
  State<_SaveNoteView> createState() => __SaveNoteViewState();
}

class __SaveNoteViewState extends State<_SaveNoteView> {
  late final QuillController contentController;

  @override
  void initState() {
    super.initState();

    contentController = QuillController.basic()..addListener(_onContentChange);
  }

  void _onContentChange() {
    context.read<SaveNoteBloc>().add(
      SaveNoteContentChanged(contentController.document),
    );
  }

  @override
  void dispose() {
    contentController.removeListener(_onContentChange);
    contentController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<SaveNoteBloc, SaveNoteState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == SaveNoteStatus.initialSuccess &&
          previous.content != current.content,
      listener: (context, state) {
        contentController
          ..document = state.content
          ..updateSelection(
            TextSelection.collapsed(offset: state.content.length),
            ChangeSource.local,
          );
      },
      child: Scaffold(
        appBar: AppBar(
          forceMaterialTransparency: true,
          actions: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                QuillToolbarHistoryButton(
                  controller: contentController,
                  isUndo: true,
                ),
                QuillToolbarHistoryButton(
                  controller: contentController,
                  isUndo: false,
                ),
              ],
            ),
            IconButton(
              onPressed: () =>
                  context.read<SaveNoteBloc>().add(const SaveNoteSaved()),
              icon: const Icon(LucideIcons.check),
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              spacing: 16,
              children: [
                const _TitleTextField(),
                QuillSimpleToolbar(
                  controller: contentController,
                  config: const QuillSimpleToolbarConfig(
                    axis: Axis.horizontal,
                    multiRowsDisplay: false,
                    showUndo: false,
                    showRedo: false,
                    showFontFamily: false,
                    showLink: false,
                    showFontSize: false,
                    showInlineCode: false,
                  ),
                ),
                QuillEditor.basic(
                  controller: contentController,
                  config: QuillEditorConfig(
                    scrollable: false,
                    placeholder: l10n.contentHint,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TitleTextField extends StatefulWidget {
  const _TitleTextField();

  @override
  State<_TitleTextField> createState() => _TitleTextFieldState();
}

class _TitleTextFieldState extends State<_TitleTextField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = TextTheme.of(context);
    return BlocListener<SaveNoteBloc, SaveNoteState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == SaveNoteStatus.initialSuccess &&
          previous.title != current.title,
      listener: (context, state) {
        _controller
          ..text = state.title
          ..selection = TextSelection.collapsed(offset: state.title.length);
      },
      child: TextField(
        controller: _controller,
        onChanged: (value) => context.read<SaveNoteBloc>().add(
          SaveNoteTitleChanged(value),
        ),
        decoration: InputDecoration(
          fillColor: Colors.transparent,
          hintText: l10n.titleHint,
          hintStyle: textTheme.titleLarge?.copyWith(
            color: Colors.grey.shade400,
            fontFamily: 'Poppins',
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
