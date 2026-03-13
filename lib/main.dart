import 'package:catatan_pintar/dashboard/dashboard.dart';
import 'package:catatan_pintar/data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter<FolderModel>(FolderModelAdapter());
  Hive.registerAdapter<NoteModel>(NoteModelAdapter());
  final folderBox = await Hive.openBox<FolderModel>('folders');
  final noteBox = await Hive.openBox<NoteModel>('notes');
  runApp(App(folderBox: folderBox, noteBox: noteBox));
}

class App extends StatelessWidget {
  const App({
    super.key,
    required this.folderBox,
    required this.noteBox,
  });

  final Box<FolderModel> folderBox;
  final Box<NoteModel> noteBox;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Catatan Pintar',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: MultiRepositoryProvider(
        providers: [
          RepositoryProvider<FolderRepository>(
            create: (context) =>
                FolderRepository(FolderLocalDataSourceImpl(folderBox)),
          ),
          RepositoryProvider(
            create: (context) =>
                NoteRepository(NoteLocalDataSourceImpl(noteBox)),
          ),
        ],
        child: const AppView(),
      ),
    );
  }
}

class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    return const DashboardScreen();
  }
}
