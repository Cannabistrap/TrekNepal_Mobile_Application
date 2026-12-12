
import 'package:flutter/material.dart';
 
import 'pages/dashboard_page.dart';
import 'pages/login_page.dart';
import 'pages/onboarding_page.dart';
import 'pages/signup_page.dart';
import 'pages/splash_page.dart';
 
// Colours taken from the mockups.
const Color _navy = Color(0xFF0F2A3D);
const Color _green = Color(0xFF3E7C59);
const Color _orange = Color(0xFFF28C38);
const Color _background = Color(0xFFF7F9FA);
const Color _border = Color(0xFFCFD9DE);
const Color _muted = Color(0xFF6B7B86);
 
class TrekNepalApp extends StatelessWidget {
  const TrekNepalApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    const squareShape = RoundedRectangleBorder();
    const inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(color: _border),
    );
 
    return MaterialApp(
      title: 'TrekNepal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: _background,
        colorScheme: ColorScheme.fromSeed(seedColor: _green).copyWith(
          primary: _orange, // main buttons
          onPrimary: Colors.white,
          secondary: _green, // logo text, links, selected items
          onSecondary: Colors.white,
          surface: _background,
          onSurface: _navy,
          onSurfaceVariant: _muted,
          outline: _border,
          outlineVariant: const Color(0xFFDDE5E9),
          surfaceTint: Colors.transparent,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: _background,
          foregroundColor: _navy,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            shape: squareShape,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            shape: squareShape,
            foregroundColor: _navy,
            backgroundColor: Colors.white,
            side: const BorderSide(color: _border),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: _green,
            shape: squareShape,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          hintStyle: TextStyle(color: Color(0xFF7A8A94)),
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          border: inputBorder,
          enabledBorder: inputBorder,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: _green, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: Color(0xFFD9483B)),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: Color(0xFFD9483B), width: 1.5),
          ),
        ),
        snackBarTheme: const SnackBarThemeData(
          shape: squareShape,
          behavior: SnackBarBehavior.floating,
        ),
      ),
      initialRoute: SplashPage.route,
      routes: {
        SplashPage.route: (_) => const SplashPage(),
        OnboardingPage.route: (_) => const OnboardingPage(),
        LoginPage.route: (_) => const LoginPage(),
        SignupPage.route: (_) => const SignupPage(),
        DashboardPage.route: (_) => const DashboardPage(),
      },
    );
  }
}
 