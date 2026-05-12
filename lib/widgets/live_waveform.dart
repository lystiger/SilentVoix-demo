import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/app_theme.dart';

class LiveWaveform extends StatefulWidget {
  const LiveWaveform({super.key, this.height = 54, this.color = AppTheme.cyan});

  final double height;
  final Color color;

  @override
  State<LiveWaveform> createState() => _LiveWaveformState();
}

class _LiveWaveformState extends State<LiveWaveform>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, _) => CustomPaint(
          painter: _WaveformPainter(
            progress: _controller.value,
            color: widget.color,
          ),
        ),
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  const _WaveformPainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    final bars = 24;
    final gap = size.width / bars;
    for (var i = 0; i < bars; i++) {
      final phase = (progress * math.pi * 2) + i * .48;
      final normalized = .35 + (math.sin(phase).abs() * .65);
      final barHeight = size.height * normalized;
      final x = i * gap + gap / 2;
      final y1 = (size.height - barHeight) / 2;
      final y2 = y1 + barHeight;
      paint.color = color.withValues(alpha: .32 + normalized * .58);
      canvas.drawLine(Offset(x, y1), Offset(x, y2), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
