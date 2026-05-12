import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/app_theme.dart';

class GloveVisualization extends StatefulWidget {
  const GloveVisualization({super.key, this.compact = false});

  final bool compact;

  @override
  State<GloveVisualization> createState() => _GloveVisualizationState();
}

class _GloveVisualizationState extends State<GloveVisualization>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: widget.compact ? 1.6 : 1.08,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, _) =>
            CustomPaint(painter: _GlovePainter(_controller.value)),
      ),
    );
  }
}

class _GlovePainter extends CustomPainter {
  const _GlovePainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * .5, size.height * .56);
    final pulse = .5 + math.sin(progress * math.pi * 2) * .5;
    final glovePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final shadowPaint = Paint()
      ..color = AppTheme.deepIndigo.withValues(alpha: .1)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24);

    final palm = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: center,
        width: size.width * .35,
        height: size.height * .36,
      ),
      const Radius.circular(34),
    );
    canvas.drawRRect(palm.shift(const Offset(0, 12)), shadowPaint);
    canvas.drawRRect(palm, glovePaint);

    final fingerPaint = Paint()..color = Colors.white;
    for (var i = 0; i < 5; i++) {
      final x = size.width * (.29 + i * .105);
      final y = size.height * (.16 + (i == 0 ? .15 : 0));
      final h = size.height * (i == 0 ? .28 : .42 - i * .025);
      final w = size.width * (i == 0 ? .075 : .075);
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, y + math.sin(progress * 6 + i) * 3, w, h),
        const Radius.circular(28),
      );
      canvas.drawRRect(rect.shift(const Offset(0, 8)), shadowPaint);
      canvas.drawRRect(rect, fingerPaint);

      final sensor = Offset(x + w / 2, y + h * .28);
      canvas.drawCircle(
        sensor,
        7 + pulse * 3,
        Paint()..color = AppTheme.cyan.withValues(alpha: .16),
      );
      canvas.drawCircle(sensor, 4, Paint()..color = AppTheme.cyan);
    }

    final linePaint = Paint()
      ..color = AppTheme.blue.withValues(alpha: .5)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawArc(
      Rect.fromCenter(
        center: center,
        width: size.width * (.62 + pulse * .08),
        height: size.height * (.62 + pulse * .08),
      ),
      -math.pi * .9,
      math.pi * 1.8,
      false,
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _GlovePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
