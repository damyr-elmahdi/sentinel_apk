// Exercises demo mode end-to-end: with `demoModeProvider` overridden to
// true, login is bypassed and the dashboard/zones/alerts screens render
// from canned data with no real backend involved.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sentinel_apk/app.dart';
import 'package:sentinel_apk/core/config/demo_mode_provider.dart';

void main() {
  testWidgets('demo mode skips login and renders zones + alerts', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [demoModeProvider.overrideWithValue(true)],
        child: const SentinelApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Login is bypassed straight to the dashboard.
    expect(find.text('Sentinel'), findsOneWidget);
    expect(find.text('Zones'), findsWidgets);
    expect(find.text('Open alerts'), findsOneWidget);

    // Zones tab shows the canned zones.
    await tester.tap(find.byIcon(Icons.map_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Zone A'), findsOneWidget);
    expect(find.text('Zone C'), findsOneWidget);

    await tester.tap(find.text('Zone A'));
    await tester.pumpAndSettle();
    expect(find.textContaining('temperature'), findsOneWidget);

    // Alerts tab shows the canned alerts.
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.warning_amber_outlined));
    await tester.pumpAndSettle();
    expect(find.text('flame · Zone zoneC'), findsOneWidget);

    await tester.tap(find.text('flame · Zone zoneC'));
    await tester.pumpAndSettle();
    expect(find.text('Resolve'), findsOneWidget);
  });
}
