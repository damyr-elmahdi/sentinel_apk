import 'package:dio/dio.dart';

import '../domain/user.dart';

/// Calls the Spring Boot `/auth` REST endpoints.
class AuthApi {
  AuthApi(this._dio);

  final Dio _dio;

  /// Returns the JWT and the authenticated user.
  Future<(String token, User user)> login(String email, String password) async {
    final response = await _dio.post('/auth/login', data: {
      'email': email,
      'password': password,
    });
    final data = response.data as Map<String, dynamic>;
    return (data['token'] as String, User.fromJson(data['user'] as Map<String, dynamic>));
  }

  Future<User> me() async {
    final response = await _dio.get('/auth/me');
    return User.fromJson(response.data as Map<String, dynamic>);
  }
}
