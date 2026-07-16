import 'package:dio/dio.dart';

import '../domain/alert.dart';

/// Calls the Spring Boot `/alerts` REST endpoints (UC8, UC9).
class AlertApi {
  AlertApi(this._dio);

  final Dio _dio;

  Future<List<Alert>> list() async {
    final response = await _dio.get('/alerts');
    return (response.data as List)
        .map((json) => Alert.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<Alert> acknowledge(String alertId) async {
    final response = await _dio.post('/alerts/$alertId/acknowledge');
    return Alert.fromJson(response.data as Map<String, dynamic>);
  }

  Future<Alert> resolve(String alertId) async {
    final response = await _dio.post('/alerts/$alertId/resolve');
    return Alert.fromJson(response.data as Map<String, dynamic>);
  }
}
