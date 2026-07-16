import '../../features/alerts/data/alert_repository_impl.dart';
import '../../features/alerts/domain/alert.dart';
import 'mock_data.dart';

class MockAlertRepository implements AlertRepository {
  final List<Alert> _alerts = List.of(MockData.alerts);

  @override
  Future<List<Alert>> list() async => List.unmodifiable(_alerts);

  @override
  Future<Alert> acknowledge(String alertId) => _transition(alertId, AlertStatus.acknowledged);

  @override
  Future<Alert> resolve(String alertId) => _transition(alertId, AlertStatus.resolved);

  Future<Alert> _transition(String alertId, AlertStatus status) async {
    final index = _alerts.indexWhere((a) => a.id == alertId);
    final updated = Alert(
      id: _alerts[index].id,
      monitoringPointId: _alerts[index].monitoringPointId,
      slot: _alerts[index].slot,
      zoneId: _alerts[index].zoneId,
      sensorType: _alerts[index].sensorType,
      severity: _alerts[index].severity,
      status: status,
      createdAt: _alerts[index].createdAt,
      triggerValue: _alerts[index].triggerValue,
      acknowledgedAt: DateTime.now(),
      acknowledgedBy: MockData.user.name,
    );
    _alerts[index] = updated;
    return updated;
  }
}
