// Basic smoke test: with no stored auth token, the app should redirect to
// and render the login screen. `AuthRepository` is faked so the test never
// touches the real secure-storage/network plugins.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sentinel_apk/app.dart';
import 'package:sentinel_apk/features/auth/domain/auth_repository.dart';
import 'package:sentinel_apk/features/auth/domain/user.dart';
import 'package:sentinel_apk/features/auth/presentation/auth_controller.dart';

class _FakeLoggedOutAuthRepository implements AuthRepository {
  @override
  Future<User?> currentUser() async => null;

  @override
  Future<User> login(String email, String password) => throw UnimplementedError();

  @override
  Future<void> logout() => throw UnimplementedError();
}

void main() {
  testWidgets('shows the login screen when logged out', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(_FakeLoggedOutAuthRepository()),
        ],
        child: const SentinelApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sentinel'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Email'), findsOneWidget);
  });
}
