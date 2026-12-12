import 'package:flutter/material.dart';

import 'login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  static const String route = '/onboarding';

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardData {
  final IconData icon;
  final String title;
  final String description;

  const _OnboardData({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  static const List<_OnboardData> _pages = [
    _OnboardData(
      icon: Icons.route,
      title: 'Track every day',
      description:
          'Create a trek like Annapurna Circuit or Langtang and record your route, distance and altitude each day.',
    ),
    _OnboardData(
      icon: Icons.photo_camera,
      title: 'Capture moments',
      description:
          'Add photos, notes and voice memos. Each one is saved with the time, altitude and place.',
    ),
    _OnboardData(
      icon: Icons.auto_stories,
      title: 'Record every day of your trek, then read it back as a story',
      description:
          'Keep the whole trek as a journal, even when there is no signal.',
    ),
  ];

  bool get _isLastPage => _currentPage == _pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goToLogin() {
    Navigator.pushReplacementNamed(context, LoginPage.route);
  }

  void _next() {
    if (_isLastPage) {
      _goToLogin();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _goToLogin,
                child: const Text('Skip'),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Gray block: replace with a real trek photo later.
                        Container(
                          height: 200,
                          width: double.infinity,
                          color: colors.outlineVariant,
                          child: Icon(
                            page.icon,
                            size: 72,
                            color: colors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 32),
                        Text(
                          page.title,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: colors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          page.description,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.4,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pages.length, (index) {
                final isActive = index == _currentPage;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: isActive ? 20 : 8,
                  height: 8,
                  color: isActive ? colors.secondary : colors.outline,
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: FilledButton(
                onPressed: _next,
                child: Text(_isLastPage ? 'Get started' : 'Next'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
              
  
    
  

