import '../../../core/storage/token_storage.dart';
import '../domain/auth_repository.dart';
import '../domain/user.dart';
import 'auth_api.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._api, this._tokenStorage);

  final AuthApi _api;
  final TokenStorage _tokenStorage;

  @override
  Future<User> login(String email, String password) async {
    final (token, user) = await _api.login(email, password);
    await _tokenStorage.save(token);
    return user;
  }

  @override
  Future<void> logout() => _tokenStorage.clear();

  @override
  Future<User?> currentUser() async {
    final token = await _tokenStorage.read();
    if (token == null) return null;
    return _api.me();
  }
}
