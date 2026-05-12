import 'package:flutter/material.dart';

import '../../core/app_theme.dart';
import '../../mock/mock_data.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final grouped = <String, List<dynamic>>{};
    for (final item in MockData.liveTranslations) {
      grouped.putIfAbsent(item.group, () => []).add(item);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        Text(
          'Conversation History',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 14),
        SearchBar(
          hintText: 'Search saved translations',
          leading: const Icon(Icons.search_rounded),
          backgroundColor: const WidgetStatePropertyAll(Colors.white),
          elevation: const WidgetStatePropertyAll(0),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        const SizedBox(height: 18),
        ...grouped.entries.expand((entry) {
          return [
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 8),
              child: Text(
                entry.key,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            ...entry.value.map(
              (item) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.sign_language_rounded,
                            color: AppTheme.blue,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'User Sign',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                          IconButton(
                            tooltip: 'Playback',
                            onPressed: () {},
                            icon: const Icon(Icons.play_circle_outline_rounded),
                          ),
                        ],
                      ),
                      Text(
                        '"${item.sign}"',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const Divider(height: 24),
                      Text(
                        'AI Speech',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '"${item.speech}"',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ];
        }),
      ],
    );
  }
}
