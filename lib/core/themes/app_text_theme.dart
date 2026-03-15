import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTextTheme {
  static final montserratTextTheme = GoogleFonts.montserratTextTheme();
  static final interTextTheme = GoogleFonts.interTextTheme();

  static final textTheme = TextTheme(
    displayLarge: montserratTextTheme.displayLarge,
    displayMedium: montserratTextTheme.displayMedium,
    displaySmall: montserratTextTheme.displaySmall,
    headlineLarge: montserratTextTheme.headlineLarge,
    headlineMedium: montserratTextTheme.headlineMedium,
    headlineSmall: montserratTextTheme.headlineSmall,
    titleLarge: montserratTextTheme.titleLarge,
    titleMedium: montserratTextTheme.titleMedium,
    titleSmall: montserratTextTheme.titleSmall,
    bodyLarge: interTextTheme.bodyLarge,
    bodyMedium: interTextTheme.bodyMedium,
    bodySmall: interTextTheme.bodySmall,
    labelLarge: interTextTheme.labelLarge,
    labelMedium: interTextTheme.labelMedium,
    labelSmall: interTextTheme.labelSmall,
  );
}
