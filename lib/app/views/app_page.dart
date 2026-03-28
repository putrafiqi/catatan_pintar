import 'package:catatan_pintar/core/core.dart';
import 'package:catatan_pintar/note_home_widget/note_home_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:go_router/go_router.dart';
import 'package:local_note_data_source/local_note_data_source.dart';
import 'package:note_repository/note_repository.dart';
import 'package:quick_actions/quick_actions.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final GoRouter _appRouter;
  late final QuickActions _quickActions;

  @override
  void initState() {
    super.initState();
    _appRouter = AppRouter.router;
    _quickActions = const QuickActions();

    _quickActions.initialize((String shortcutType) {
      if (shortcutType == 'action_add_note') {
        _appRouter.go('/notes/new');
      } else if (shortcutType == 'action_search_note') {
        _appRouter.go('/notes/search');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<NoteRepository>(
      create: (context) => NoteRepositoryImpl(SqfliteLocalNoteDataSource()),
      dispose: (repo) async => await repo.dispose(),
      child: BlocProvider(
        lazy: false,
        create: (context) =>
            NoteHomeWidgetBloc(context.read<NoteRepository>())
              ..add(const NoteHomeWidgetStarted()),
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
          routerConfig: _appRouter,
          builder: (context, child) {
            final l10n = context.l10n;

            _quickActions.setShortcutItems([
              ShortcutItem(
                type: 'action_add_note',
                localizedTitle: l10n.addNoteShortcut,
                icon: 'ic_add_note',
              ),
              ShortcutItem(
                type: 'action_search_note',
                localizedTitle: l10n.searchNoteShortcut,
                icon: 'ic_search_note',
              ),
            ]);
            return child ?? const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
