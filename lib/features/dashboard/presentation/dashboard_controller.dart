import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../alerts/presentation/alerts_controller.dart';
import '../../zones/presentation/zones_controller.dart';

class DashboardSummary {
  const DashboardSummary({
    required this.zoneCount,
    required this.openAlertCount,
    required this.criticalZoneCount,
  });

  final int zoneCount;
  final int openAlertCount;
  final int criticalZoneCount;
}

/// Aggregates zones + alerts into the counters shown on the dashboard.
final dashboardSummaryProvider = Provider<AsyncValue<DashboardSummary>>((ref) {
  final zones = ref.watch(zonesListProvider);
  final alerts = ref.watch(alertsListProvider);

  if (zones.isLoading || alerts.isLoading) return const AsyncLoading();
  if (zones.hasError) return AsyncError(zones.error!, zones.stackTrace!);
  if (alerts.hasError) return AsyncError(alerts.error!, alerts.stackTrace!);

  final zoneList = zones.requireValue;
  final alertList = alerts.requireValue;
  return AsyncData(
    DashboardSummary(
      zoneCount: zoneList.length,
      openAlertCount: alertList.where((a) => a.status.name == 'open').length,
      criticalZoneCount: zoneList.where((z) => z.status.name == 'critical').length,
    ),
  );
});
