import 'package:catatan_pintar/core/core.dart';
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
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        localizationsDelegates: [
          ...AppLocalizations.localizationsDelegates,
          FlutterQuillLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        onGenerateTitle: (context) => context.l10n.appName,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
