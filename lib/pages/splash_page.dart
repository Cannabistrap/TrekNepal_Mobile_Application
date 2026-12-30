import 'package:material_ui/material_ui.dart';

import 'onboarding_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  static const String route = '/';

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    // Wait a moment, then go to onboarding.
    // Later: check for a saved login token here and go to the dashboard instead.
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, OnboardingPage.route);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.secondary,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.terrain, size: 80, color: colors.onSecondary),
            const SizedBox(height: 16),
            Text(
              'TrekNepal',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: colors.onSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your trek, day by day',
              style: TextStyle(fontSize: 14, color: colors.onSecondary),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colors.onSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
