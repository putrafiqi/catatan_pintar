// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Catatan Pintar';

  @override
  String get titleHint => 'Judul';

  @override
  String get failureToSaveNote => 'Gagal menyimpan catatan';

  @override
  String get failureToSaveFolder => 'Gagal menyimpan folder';

  @override
  String get contentHint => 'Mulai mengetik';

  @override
  String get nameHint => 'Nama';

  @override
  String get cancel => 'Batal';

  @override
  String get save => 'Simpan';

  @override
  String get titleSaveFolder => 'Simpan Folder';

  @override
  String get searchNoteHint => 'Cari Catatan';

  @override
  String get allFolders => 'Semua';

  @override
  String get addNoteShortcut => 'Tambah Catatan';

  @override
  String get searchNoteShortcut => 'Cari Catatan';
}
