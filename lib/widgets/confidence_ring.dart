import 'package:flutter/material.dart';

import '../core/app_theme.dart';

class ConfidenceRing extends StatelessWidget {
  const ConfidenceRing({
    super.key,
    required this.value,
    this.size = 112,
    this.label = 'AI confidence',
  });

  final int value;
  final double size;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: value / 100),
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOutCubic,
            builder: (_, progress, _) => CircularProgressIndicator(
              value: progress,
              strokeWidth: 9,
              strokeCap: StrokeCap.round,
              backgroundColor: AppTheme.blue.withValues(alpha: .1),
              color: value >= 90 ? AppTheme.emerald : AppTheme.cyan,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('$value%', style: Theme.of(context).textTheme.titleLarge),
              Text(
                label,
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontSize: 11, height: 1.1),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
