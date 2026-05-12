import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:silentvoix_demo/widgets/brand_logo.dart';

void main() {
  testWidgets('Brand logo renders SilentVoix wordmark', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: Center(child: BrandLogo())),
      ),
    );

    expect(find.text('SilentVoix'), findsOneWidget);
    expect(find.byIcon(Icons.sign_language_rounded), findsOneWidget);
  });
}
