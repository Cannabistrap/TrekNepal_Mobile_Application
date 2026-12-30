import 'package:material_ui/material_ui.dart';

/// All colours used in the app. Use these instead of writing hex codes in pages.
class AppColors {
  AppColors._();

  static const Color navy = Color(0xFF0F2A3D);
  static const Color green = Color(0xFF3E7C59);
  static const Color greenLight = Color(0xFFE3EFE8);
  static const Color orange = Color(0xFFF28C38);
  static const Color orangeLight = Color(0xFFFDE9D6);
  static const Color background = Color(0xFFF7F9FA);
  static const Color border = Color(0xFFCFD9DE);
  static const Color soft = Color(0xFFDDE5E9);
  static const Color muted = Color(0xFF6B7B86);
  static const Color error = Color(0xFFD9483B);
}

/// Font family name. It must match the "family" in pubspec.yaml.
const String kFontFamily = 'Poppins';

const TextTheme _textTheme = TextTheme(
  headlineLarge: TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w700,
    color: AppColors.navy,
  ),
  headlineMedium: TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.navy,
  ),
  titleLarge: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.navy,
  ),
  titleMedium: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.navy,
  ),
  bodyLarge: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.navy,
  ),
  bodyMedium: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.navy,
  ),
  bodySmall: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.muted,
  ),
  labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
  labelMedium: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.navy,
  ),
);

/// The one theme used by the whole app (flat, square corners, as in the mockups).
ThemeData getApplicationTheme() {
  const squareShape = RoundedRectangleBorder();
  const inputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.zero,
    borderSide: BorderSide(color: AppColors.border),
  );

  return ThemeData(
    useMaterial3: true,
    fontFamily: kFontFamily,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.green).copyWith(
      primary: AppColors.orange, // main buttons
      onPrimary: Colors.white,
      secondary: AppColors.green, // logo text, links, selected items
      onSecondary: Colors.white,
      surface: AppColors.background,
      onSurface: AppColors.navy,
      onSurfaceVariant: AppColors.muted,
      outline: AppColors.border,
      outlineVariant: AppColors.soft,
      error: AppColors.error,
      surfaceTint: Colors.transparent,
    ),
    textTheme: _textTheme,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.navy,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(50),
        shape: squareShape,
        textStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontFamily: kFontFamily,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(50),
        shape: squareShape,
        foregroundColor: AppColors.navy,
        backgroundColor: Colors.white,
        side: const BorderSide(color: AppColors.border),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontFamily: kFontFamily,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.green,
        shape: squareShape,
        textStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontFamily: kFontFamily,
        ),
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      hintStyle: TextStyle(color: Color(0xFF7A8A94), fontSize: 14),
      contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 15),
      border: inputBorder,
      enabledBorder: inputBorder,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(color: AppColors.green, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(color: AppColors.error, width: 1.5),
      ),
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Colors.white,
      elevation: 0,
      height: 66,
      indicatorColor: AppColors.greenLight,
      indicatorShape: RoundedRectangleBorder(),
      surfaceTintColor: Colors.transparent,
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.soft,
      thickness: 1,
      space: 1,
    ),
    snackBarTheme: const SnackBarThemeData(
      shape: squareShape,
      behavior: SnackBarBehavior.floating,
    ),
  );
}
