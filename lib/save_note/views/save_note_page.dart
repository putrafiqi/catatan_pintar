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
      create: (context) =>
          SaveNoteBloc(
            context.read<NoteRepository>(),
          )..add(
            SaveNoteInitialized(
              initialNoteId: initialNoteId,
              folderId: folderId,
            ),
          ),
      child: BlocConsumer<SaveNoteBloc, SaveNoteState>(
        listenWhen: (previous, current) =>
            previous.status != current.status &&
            (current.status == SaveNoteStatus.initialFailure ||
                current.status == SaveNoteStatus.failure),
        listener: (context, state) {
          if (state.status == SaveNoteStatus.initialFailure) {
            context.pop();
          } else if (state.status == SaveNoteStatus.failure) {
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
          }
        },
        buildWhen: (previous, current) =>
            previous.status != current.status &&
            current.status == SaveNoteStatus.initialSuccess,
        builder: (context, state) {
          if (state.status == SaveNoteStatus.initialSuccess) {
            return const _SaveNoteView();
          } else {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
        },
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

    contentController = QuillController.basic()
      ..document = context.read<SaveNoteBloc>().state.content
      ..addListener(_onContentChange);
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
    return Scaffold(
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
              const _TitleTextFormField(),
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
    );
  }
}

class _TitleTextFormField extends StatelessWidget {
  const _TitleTextFormField();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = TextTheme.of(context);
    return TextFormField(
      initialValue: context.read<SaveNoteBloc>().state.title,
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
    );
  }
}
