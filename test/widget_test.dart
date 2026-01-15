// This is a basic Flutter widget test for EcoPoints app.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:eco_points/app.dart';

void main() {
  testWidgets('App should build without errors', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: EcoPointsApp()));

    // Verify that the app builds
    expect(find.byType(EcoPointsApp), findsOneWidget);
  });
}
