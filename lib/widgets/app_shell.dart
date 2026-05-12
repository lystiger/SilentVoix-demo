import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/app_theme.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child, required this.location});

  final Widget child;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: child),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indexFor(location),
        height: 74,
        backgroundColor: Colors.white,
        indicatorColor: AppTheme.blue.withValues(alpha: .12),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.waves_outlined),
            selectedIcon: Icon(Icons.waves_rounded),
            label: 'Live',
          ),
          NavigationDestination(
            icon: Icon(Icons.emergency_outlined),
            selectedIcon: Icon(Icons.emergency_rounded),
            label: 'SOS',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline_rounded),
            selectedIcon: Icon(Icons.chat_bubble_rounded),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.bluetooth_outlined),
            selectedIcon: Icon(Icons.bluetooth_connected_rounded),
            label: 'Device',
          ),
        ],
        onDestinationSelected: (index) => context.go(_pathFor(index)),
      ),
    );
  }

  int _indexFor(String path) {
    return switch (path) {
      '/translate' => 1,
      '/emergency' => 2,
      '/history' => 3,
      '/device' => 4,
      _ => 0,
    };
  }

  String _pathFor(int index) {
    return switch (index) {
      1 => '/translate',
      2 => '/emergency',
      3 => '/history',
      4 => '/device',
      _ => '/',
    };
  }
}
