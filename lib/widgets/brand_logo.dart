import 'package:flutter/material.dart';

import '../core/app_theme.dart';

class BrandLogo extends StatelessWidget {
  const BrandLogo({
    super.key,
    this.size = 72,
    this.showWordmark = true,
    this.wordmarkColor,
  });

  final double size;
  final bool showWordmark;
  final Color? wordmarkColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppTheme.deepIndigo, AppTheme.blue, AppTheme.cyan],
            ),
          ),
          child: Icon(
            Icons.sign_language_rounded,
            size: size * .52,
            color: Colors.white,
          ),
        ),
        if (showWordmark) ...[
          const SizedBox(width: 14),
          Text(
            'SilentVoix',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(color: wordmarkColor),
          ),
        ],
      ],
    );
  }
}
