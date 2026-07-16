import 'package:dio/dio.dart';

import '../domain/presence.dart';
import '../domain/telemetry.dart';
import '../domain/zone.dart';

/// Calls the Spring Boot `/zones` REST endpoints. Live updates arrive over
/// WebSocket separately (see `WsClient`); this is for the initial snapshot.
class ZoneApi {
  ZoneApi(this._dio);

  final Dio _dio;

  Future<List<Zone>> list() async {
    final response = await _dio.get('/zones');
    return (response.data as List)
        .map((json) => Zone.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Telemetry>> telemetry(String zoneId) async {
    final response = await _dio.get('/zones/$zoneId/telemetry');
    return (response.data as List)
        .map((json) => Telemetry.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Presence>> presence(String zoneId) async {
    final response = await _dio.get('/zones/$zoneId/presence');
    return (response.data as List)
        .map((json) => Presence.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
