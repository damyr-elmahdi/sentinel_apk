import '../../features/zones/data/zone_repository_impl.dart';
import '../../features/zones/domain/presence.dart';
import '../../features/zones/domain/telemetry.dart';
import '../../features/zones/domain/zone.dart';
import 'mock_data.dart';

class MockZoneRepository implements ZoneRepository {
  @override
  Future<List<Zone>> list() async => MockData.zones;

  @override
  Future<List<Telemetry>> telemetry(String zoneId) async => MockData.telemetryFor(zoneId);

  @override
  Future<List<Presence>> presence(String zoneId) async => MockData.presenceFor(zoneId);
}
