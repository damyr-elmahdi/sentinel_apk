import '../../features/alerts/domain/alert.dart';
import '../../features/auth/domain/user.dart';
import '../../features/zones/domain/presence.dart';
import '../../features/zones/domain/telemetry.dart';
import '../../features/zones/domain/zone.dart';

/// Canned data used when `AppConfig.demoMode` is true, so the app can be
/// browsed end-to-end without a running backend. See [AppConfig.demoMode].
class MockData {
  MockData._();

  static const user = User(
    id: 'demo-user',
    name: 'Demo Operator',
    email: 'operator@sentinel.demo',
    role: Role.operator,
    phoneNumber: '+33 6 00 00 00 00',
  );

  static final zones = [
    const Zone(id: 'zoneA', facilityId: 'facility-1', name: 'Zone A', status: ZoneStatus.normal, employeesInsideCount: 3),
    const Zone(id: 'zoneB', facilityId: 'facility-1', name: 'Zone B', status: ZoneStatus.warning, employeesInsideCount: 1),
    const Zone(id: 'zoneC', facilityId: 'facility-1', name: 'Zone C', status: ZoneStatus.critical, employeesInsideCount: 0),
    const Zone(id: 'zoneD', facilityId: 'facility-1', name: 'Zone D', status: ZoneStatus.normal, employeesInsideCount: 2),
  ];

  static List<Telemetry> telemetryFor(String zoneId) {
    final now = DateTime.now();
    return [
      Telemetry(
        monitoringPointId: '$zoneId-mp1',
        slot: 1,
        zoneId: zoneId,
        type: SensorType.temperature,
        value: zoneId == 'zoneC' ? 68.5 : 22.4,
        timestamp: now,
      ),
      Telemetry(
        monitoringPointId: '$zoneId-mp1',
        slot: 2,
        zoneId: zoneId,
        type: SensorType.humidity,
        value: 45.0,
        timestamp: now,
      ),
      Telemetry(
        monitoringPointId: '$zoneId-mp1',
        slot: 3,
        zoneId: zoneId,
        type: SensorType.gas,
        value: zoneId == 'zoneB' ? 380.0 : 12.0,
        timestamp: now,
      ),
      Telemetry(
        monitoringPointId: '$zoneId-mp1',
        slot: 4,
        zoneId: zoneId,
        type: SensorType.flame,
        value: zoneId == 'zoneC' ? 1.0 : 0.0,
        timestamp: now,
      ),
      Telemetry(
        monitoringPointId: '$zoneId-mp1',
        slot: 5,
        zoneId: zoneId,
        type: SensorType.waterLeak,
        value: 0.0,
        timestamp: now,
      ),
    ];
  }

  static List<Presence> presenceFor(String zoneId) {
    if (zoneId == 'zoneC') return [];
    final now = DateTime.now();
    return [
      Presence(badgeId: '$zoneId-badge-1', holderName: 'Amine K.', since: now.subtract(const Duration(hours: 2))),
      if (zoneId != 'zoneB')
        Presence(badgeId: '$zoneId-badge-2', holderName: 'Sarah B.', since: now.subtract(const Duration(minutes: 40))),
    ];
  }

  static final alerts = [
    Alert(
      id: 'alert-1',
      monitoringPointId: 'zoneC-mp1',
      slot: 4,
      zoneId: 'zoneC',
      sensorType: 'flame',
      severity: AlertSeverity.critical,
      status: AlertStatus.open,
      createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
      triggerValue: 1.0,
    ),
    Alert(
      id: 'alert-2',
      monitoringPointId: 'zoneB-mp1',
      slot: 3,
      zoneId: 'zoneB',
      sensorType: 'gas',
      severity: AlertSeverity.warning,
      status: AlertStatus.acknowledged,
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      triggerValue: 380.0,
      acknowledgedAt: DateTime.now().subtract(const Duration(minutes: 50)),
      acknowledgedBy: 'Demo Operator',
    ),
    Alert(
      id: 'alert-3',
      monitoringPointId: 'zoneA-mp1',
      slot: 1,
      zoneId: 'zoneA',
      sensorType: 'temperature',
      severity: AlertSeverity.normal,
      status: AlertStatus.resolved,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      triggerValue: 26.0,
      acknowledgedAt: DateTime.now().subtract(const Duration(hours: 23)),
      acknowledgedBy: 'Demo Operator',
    ),
  ];
}
