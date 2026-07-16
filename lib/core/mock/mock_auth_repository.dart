import '../../features/auth/domain/auth_repository.dart';
import '../../features/auth/domain/user.dart';
import 'mock_data.dart';

class MockAuthRepository implements AuthRepository {
  @override
  Future<User> login(String email, String password) async => MockData.user;

  @override
  Future<void> logout() async {}

  @override
  Future<User?> currentUser() async => MockData.user;
}
