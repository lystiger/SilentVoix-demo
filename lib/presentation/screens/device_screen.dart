import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/app_theme.dart';
import '../../mock/mock_data.dart';
import '../../widgets/glove_visualization.dart';
import '../../widgets/status_card.dart';

class DeviceScreen extends StatelessWidget {
  const DeviceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final device = MockData.device;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        Text(
          'Device Management',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'SilentVoix Glove G1 is connected.',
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
              const GloveVisualization(compact: true),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Connected glove',
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(color: Colors.white),
                    ),
                  ),
                  const Icon(
                    Icons.bluetooth_connected_rounded,
                    color: AppTheme.emerald,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  device.firmware,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withValues(alpha: .74),
                  ),
                ),
              ),
            ],
          ),
        ).animate().fadeIn(duration: 500.ms).slideY(begin: .04, end: 0),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: MediaQuery.sizeOf(context).width > 720 ? 4 : 2,
          childAspectRatio: 1.35,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            StatusCard(
              icon: Icons.battery_6_bar_rounded,
              label: 'Battery health',
              value: '${device.battery}%',
              color: AppTheme.emerald,
            ),
            StatusCard(
              icon: Icons.sensors_rounded,
              label: 'Sensor health',
              value: '${device.sensorHealth}%',
              color: AppTheme.cyan,
            ),
            StatusCard(
              icon: Icons.tune_rounded,
              label: 'Calibration',
              value: '${device.calibration}%',
              color: AppTheme.blue,
            ),
            const StatusCard(
              icon: Icons.memory_rounded,
              label: 'AI module',
              value: 'Active',
              color: AppTheme.deepIndigo,
            ),
          ],
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.restart_alt_rounded),
          label: const Text('Run Sensor Calibration'),
        ),
      ],
    );
  }
}
