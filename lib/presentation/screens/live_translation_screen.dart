import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/app_theme.dart';
import '../../mock/mock_data.dart';
import '../../widgets/confidence_ring.dart';
import '../../widgets/glove_visualization.dart';
import '../../widgets/live_waveform.dart';

class LiveTranslationScreen extends StatefulWidget {
  const LiveTranslationScreen({super.key});

  @override
  State<LiveTranslationScreen> createState() => _LiveTranslationScreenState();
}

class _LiveTranslationScreenState extends State<LiveTranslationScreen> {
  int _index = 0;
  int _stage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 1600), (_) {
      setState(() {
        _stage = (_stage + 1) % 4;
        if (_stage == 0) _index = (_index + 1) % 4;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = MockData.liveTranslations[_index];
    final status = switch (_stage) {
      0 => 'Gesture detected',
      1 => 'AI processing',
      2 => 'Translation ready',
      _ => 'Voice playback',
    };

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        Text(
          'Live Translation',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          'Real-time gesture recognition demo',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppTheme.deepIndigo,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              const GloveVisualization(),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      status,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(color: Colors.white),
                    ),
                  ),
                  Container(
                        width: 14,
                        height: 14,
                        decoration: const BoxDecoration(
                          color: AppTheme.emerald,
                          shape: BoxShape.circle,
                        ),
                      )
                      .animate(
                        onPlay: (controller) =>
                            controller.repeat(reverse: true),
                      )
                      .scale(
                        begin: const Offset(.7, .7),
                        end: const Offset(1.35, 1.35),
                      ),
                ],
              ),
              const SizedBox(height: 12),
              LiveWaveform(
                color: Colors.white.withValues(alpha: .86),
                height: 46,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 420),
                    child: Column(
                      key: ValueKey(item.speech),
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Translated speech',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.speech,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Sign input: ${item.sign}',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                ConfidenceRing(value: item.confidence, size: 104),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.volume_up_rounded),
          label: const Text('Play Voice Output'),
        ),
      ],
    );
  }
}
