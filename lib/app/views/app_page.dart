import 'package:catatan_pintar/note_overview/note_overview.dart';
import 'package:catatan_pintar/save_note/save_note.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:local_note_api/local_note_api.dart';
import 'package:note_repository/note_repository.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<INoteRepository>(
      create: (context) => NoteRepository(LocalNoteApi()),
      dispose: (repo) async => await repo.dispose(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Catatan Pintar',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          textTheme: GoogleFonts.poppinsTextTheme(),
        ),
        home: BlocProvider(
          create: (context) => NoteOverviewBloc(
            context.read<INoteRepository>(),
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
