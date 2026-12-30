import 'package:material_ui/material_ui.dart';

import 'pages/dashboard_page.dart';
import 'pages/login_page.dart';
import 'pages/onboarding_page.dart';
import 'pages/signup_page.dart';
import 'pages/splash_page.dart';
import 'theme/theme_data.dart';

class TrekNepalApp extends StatelessWidget {
  const TrekNepalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TrekNepal',
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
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
