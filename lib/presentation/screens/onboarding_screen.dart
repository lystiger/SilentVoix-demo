import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../core/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  final _pages = const [
    (Icons.back_hand_rounded, 'Wear the glove', 'Sensors read natural signs.'),
    (
      Icons.sign_language_rounded,
      'Perform gestures',
      'Move as you normally communicate.',
    ),
    (
      Icons.auto_awesome_rounded,
      'AI translates',
      'Speech and text appear instantly.',
    ),
    (
      Icons.forum_rounded,
      'Communicate naturally',
      'Conversations feel simple again.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _pages.length,
                  onPageChanged: (value) => setState(() => _page = value),
                  itemBuilder: (context, index) {
                    final item = _pages[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                              width: 210,
                              height: 210,
                              decoration: BoxDecoration(
                                color: AppTheme.blue.withValues(alpha: .09),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                item.$1,
                                size: 102,
                                color: AppTheme.blue,
                              ),
                            )
                            .animate(
                              onPlay: (controller) =>
                                  controller.repeat(reverse: true),
                            )
                            .scale(
                              begin: const Offset(1, 1),
                              end: const Offset(1.04, 1.04),
                              duration: 1700.ms,
                            ),
                        const SizedBox(height: 34),
                        Text(
                          item.$2,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          item.$3,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _pages.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: _page == index ? 26 : 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: _page == index
                          ? AppTheme.blue
                          : AppTheme.blue.withValues(alpha: .22),
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              FilledButton(
                onPressed: () => context.go('/'),
                child: Text(
                  _page == _pages.length - 1
                      ? 'Start Experience'
                      : 'Start Experience',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
