import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/demo_mode_provider.dart';
import '../../../core/mock/mock_zone_repository.dart';
import '../../../core/network/ws_client.dart';
import '../../auth/presentation/auth_controller.dart';
import '../data/zone_api.dart';
import '../data/zone_repository_impl.dart';
import '../domain/presence.dart';
import '../domain/telemetry.dart';
import '../domain/zone.dart';

final zoneApiProvider = Provider((ref) => ZoneApi(ref.watch(apiClientProvider).dio));

final zoneRepositoryProvider = Provider<ZoneRepository>((ref) {
  if (ref.watch(demoModeProvider)) return MockZoneRepository();
  return ZoneRepositoryImpl(ref.watch(zoneApiProvider));
});

final wsClientProvider = Provider((ref) => WsClient(ref.watch(tokenStorageProvider)));

final zonesListProvider = FutureProvider<List<Zone>>(
  (ref) => ref.watch(zoneRepositoryProvider).list(),
);

/// Live telemetry for a zone: REST snapshot first, then STOMP updates as
/// they arrive on `/topic/zones/{zoneId}/telemetry`.
final zoneTelemetryProvider =
    StreamProvider.family<List<Telemetry>, String>((ref, zoneId) async* {
  final repository = ref.watch(zoneRepositoryProvider);
  final readings = {
    for (final reading in await repository.telemetry(zoneId))
      '${reading.monitoringPointId}-${reading.slot}': reading,
  };
  yield readings.values.toList();

  if (ref.watch(demoModeProvider)) return; // no live backend to subscribe to in demo mode

  final ws = ref.watch(wsClientProvider);
  await ws.connect();
  final controller = StreamController<List<Telemetry>>();
  final unsubscribe = ws.subscribe('/topic/zones/$zoneId/telemetry', (frame) {
    if (frame.body == null) return;
    final reading = Telemetry.fromJson(jsonDecode(frame.body!) as Map<String, dynamic>);
    readings['${reading.monitoringPointId}-${reading.slot}'] = reading;
    controller.add(readings.values.toList());
  });
  ref.onDispose(() {
    unsubscribe?.call();
    controller.close();
  });
  yield* controller.stream;
});

final zonePresenceProvider =
    FutureProvider.family<List<Presence>, String>((ref, zoneId) {
  return ref.watch(zoneRepositoryProvider).presence(zoneId);
});
