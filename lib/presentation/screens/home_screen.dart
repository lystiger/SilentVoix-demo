import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/app_theme.dart';
import '../../mock/mock_data.dart';
import '../../widgets/action_tile.dart';
import '../../widgets/animated_translation_card.dart';
import '../../widgets/brand_logo.dart';
import '../../widgets/status_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        Row(
          children: [
            const BrandLogo(size: 44, showWordmark: false),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good Morning',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    'Glove connected and ready',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.emerald.withValues(alpha: .1),
                borderRadius: BorderRadius.circular(99),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.bluetooth_connected_rounded,
                    size: 18,
                    color: AppTheme.emerald,
                  ),
                  SizedBox(width: 6),
                  Text(
                    '82%',
                    style: TextStyle(
                      color: AppTheme.emerald,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const AnimatedTranslationCard(),
        const SizedBox(height: 18),
        GridView.count(
          crossAxisCount: MediaQuery.sizeOf(context).width > 720 ? 4 : 2,
          childAspectRatio: 1.55,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            StatusCard(
              icon: Icons.battery_6_bar_rounded,
              label: 'Battery',
              value: '82%',
              color: AppTheme.emerald,
            ),
            StatusCard(
              icon: Icons.bluetooth_connected_rounded,
              label: 'Bluetooth',
              value: 'Connected',
            ),
            StatusCard(
              icon: Icons.sensors_rounded,
              label: 'Sensors',
              value: 'Active',
              color: AppTheme.cyan,
            ),
            StatusCard(
              icon: Icons.auto_awesome_rounded,
              label: 'AI Engine',
              value: 'Ready',
              color: AppTheme.deepIndigo,
            ),
          ],
        ),
        const SizedBox(height: 18),
        Text('Quick Actions', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: MediaQuery.sizeOf(context).width > 720 ? 4 : 2,
          childAspectRatio: 2.45,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            ActionTile(
              icon: Icons.play_arrow_rounded,
              label: 'Start Translation',
              onTap: () => context.go('/translate'),
            ),
            ActionTile(
              icon: Icons.volume_up_rounded,
              label: 'Voice Playback',
              onTap: () {},
            ),
            ActionTile(
              icon: Icons.emergency_rounded,
              label: 'Emergency Mode',
              color: AppTheme.softRed,
              onTap: () => context.go('/emergency'),
            ),
            ActionTile(
              icon: Icons.bookmark_add_rounded,
              label: 'Save Conversation',
              color: AppTheme.emerald,
              onTap: () => context.go('/history'),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Recent Conversations',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 10),
        ...MockData.liveTranslations
            .take(4)
            .map(
              (item) => Card(
                child: ListTile(
                  minVerticalPadding: 14,
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFEFF6FF),
                    child: Icon(
                      Icons.sign_language_rounded,
                      color: AppTheme.blue,
                    ),
                  ),
                  title: Text(
                    item.speech,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    '${item.time}  -  ${item.confidence}% confidence',
                  ),
                  trailing: const Icon(Icons.play_circle_outline_rounded),
                ),
              ),
            ),
      ],
    );
  }
}
