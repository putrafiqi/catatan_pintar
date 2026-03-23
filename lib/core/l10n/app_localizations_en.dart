// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Smart Notes';

  @override
  String get titleHint => 'Title';

  @override
  String get failureToSaveNote => 'Failed to save the note';

  @override
  String get contentHint => 'Start typing';
}
