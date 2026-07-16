import '../domain/presence.dart';
import '../domain/telemetry.dart';
import '../domain/zone.dart';
import 'zone_api.dart';

abstract class ZoneRepository {
  Future<List<Zone>> list();
  Future<List<Telemetry>> telemetry(String zoneId);
  Future<List<Presence>> presence(String zoneId);
}

class ZoneRepositoryImpl implements ZoneRepository {
  ZoneRepositoryImpl(this._api);

  final ZoneApi _api;

  @override
  Future<List<Zone>> list() => _api.list();

  @override
  Future<List<Telemetry>> telemetry(String zoneId) => _api.telemetry(zoneId);

  @override
  Future<List<Presence>> presence(String zoneId) => _api.presence(zoneId);
}
