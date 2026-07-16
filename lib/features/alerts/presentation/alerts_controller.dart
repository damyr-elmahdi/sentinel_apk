import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/demo_mode_provider.dart';
import '../../../core/mock/mock_alert_repository.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../zones/presentation/zones_controller.dart' show wsClientProvider;
import '../data/alert_api.dart';
import '../data/alert_repository_impl.dart';
import '../domain/alert.dart';

final alertApiProvider = Provider((ref) => AlertApi(ref.watch(apiClientProvider).dio));

final alertRepositoryProvider = Provider<AlertRepository>((ref) {
  if (ref.watch(demoModeProvider)) return MockAlertRepository();
  return AlertRepositoryImpl(ref.watch(alertApiProvider));
});

/// Live alert feed: REST snapshot first, then STOMP updates on `/topic/alerts`.
final alertsListProvider = StreamProvider<List<Alert>>((ref) async* {
  final repository = ref.watch(alertRepositoryProvider);
  final alerts = {for (final alert in await repository.list()) alert.id: alert};
  yield alerts.values.toList()..sortByCreatedAtDesc();

  if (ref.watch(demoModeProvider)) return; // no live backend to subscribe to in demo mode

  final ws = ref.watch(wsClientProvider);
  await ws.connect();
  final controller = StreamController<List<Alert>>();
  final unsubscribe = ws.subscribe('/topic/alerts', (frame) {
    if (frame.body == null) return;
    final alert = Alert.fromJson(jsonDecode(frame.body!) as Map<String, dynamic>);
    alerts[alert.id] = alert;
    controller.add(alerts.values.toList()..sortByCreatedAtDesc());
  });
  ref.onDispose(() {
    unsubscribe?.call();
    controller.close();
  });
  yield* controller.stream;
});

extension on List<Alert> {
  void sortByCreatedAtDesc() => sort((a, b) => b.createdAt.compareTo(a.createdAt));
}

class AlertActionsController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> acknowledge(String alertId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(alertRepositoryProvider).acknowledge(alertId));
    ref.invalidate(alertsListProvider);
  }

  Future<void> resolve(String alertId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(alertRepositoryProvider).resolve(alertId));
    ref.invalidate(alertsListProvider);
  }
}

final alertActionsControllerProvider =
    NotifierProvider<AlertActionsController, AsyncValue<void>>(AlertActionsController.new);
