import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../core/app_theme.dart';
import '../../widgets/brand_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 2300), () {
      if (mounted) context.go('/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.deepIndigo,
      body: Center(
        child:
            Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const BrandLogo(size: 88, wordmarkColor: Colors.white),
                    const SizedBox(height: 18),
                    Text(
                      'Breaking Communication Barriers',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white.withValues(alpha: .78),
                      ),
                    ),
                  ],
                )
                .animate()
                .fadeIn(duration: 700.ms)
                .slideY(begin: .08, end: 0, curve: Curves.easeOutCubic),
      ),
    );
  }
}
