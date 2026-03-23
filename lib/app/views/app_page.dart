import 'package:catatan_pintar/core/core.dart';
import 'package:catatan_pintar/note_overview/note_overview.dart';
import 'package:catatan_pintar/save_note/save_note.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:local_note_data_source/local_note_data_source.dart';
import 'package:note_repository/note_repository.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<NoteRepository>(
      create: (context) => NoteRepositoryImpl(SqfliteLocalNoteDataSource()),
      dispose: (repo) async => await repo.dispose(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        localizationsDelegates: [
          ...AppLocalizations.localizationsDelegates,
          FlutterQuillLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        onGenerateTitle: (context) => context.l10n.appName,
        home: BlocProvider(
          create: (context) => NoteOverviewBloc(
            context.read<NoteRepository>(),
          )..add(const NoteOverviewSubscriptionRequested()),
          child: const _AppView(),
        ),
      ),
    );
  }
}

class _AppView extends StatelessWidget {
  const _AppView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const SafeArea(child: NoteOverviewPage()),
      extendBody: true,
      extendBodyBehindAppBar: true,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            SaveNotePage.route(
              folderId:
                  context.read<NoteOverviewBloc>().state.selectedFolderId <= 0
                  ? null
                  : context.read<NoteOverviewBloc>().state.selectedFolderId,
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
