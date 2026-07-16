import '../domain/alert.dart';
import 'alert_api.dart';

abstract class AlertRepository {
  Future<List<Alert>> list();
  Future<Alert> acknowledge(String alertId);
  Future<Alert> resolve(String alertId);
}

class AlertRepositoryImpl implements AlertRepository {
  AlertRepositoryImpl(this._api);

  final AlertApi _api;

  @override
  Future<List<Alert>> list() => _api.list();

  @override
  Future<Alert> acknowledge(String alertId) => _api.acknowledge(alertId);

  @override
  Future<Alert> resolve(String alertId) => _api.resolve(alertId);
}
