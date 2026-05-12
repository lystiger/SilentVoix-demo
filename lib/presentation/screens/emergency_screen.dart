import 'package:flutter/material.dart';

import '../../core/app_theme.dart';
import '../../mock/mock_data.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        Text(
          'Emergency Assistance',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'Large one-tap messages for high-stress moments.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 18),
        ...MockData.emergencyActions.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Material(
              color: item.$3 == 'Medical' ? AppTheme.softRed : Colors.white,
              borderRadius: BorderRadius.circular(8),
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Row(
                    children: [
                      Icon(
                        _iconFor(item.$3),
                        size: 34,
                        color: item.$3 == 'Medical'
                            ? Colors.white
                            : AppTheme.blue,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.$1,
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    color: item.$3 == 'Medical'
                                        ? Colors.white
                                        : AppTheme.ink,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.$2,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: item.$3 == 'Medical'
                                        ? Colors.white.withValues(alpha: .82)
                                        : AppTheme.muted,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: item.$3 == 'Medical'
                            ? Colors.white
                            : AppTheme.muted,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppTheme.deepIndigo,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'SilentVoix can speak critical needs clearly when signing is the fastest way to communicate.',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: Colors.white),
          ),
        ),
      ],
    );
  }

  IconData _iconFor(String key) {
    return switch (key) {
      'Medical' => Icons.local_hospital_rounded,
      'Assist' => Icons.support_agent_rounded,
      'Family' => Icons.family_restroom_rounded,
      _ => Icons.location_on_rounded,
    };
  }
}
