import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/demo_mode_provider.dart';
import '../../../core/mock/mock_auth_repository.dart';
import '../../../core/network/api_client.dart';
import '../../../core/storage/token_storage.dart';
import '../data/auth_api.dart';
import '../data/auth_repository_impl.dart';
import '../domain/auth_repository.dart';
import '../domain/user.dart';

final tokenStorageProvider = Provider((ref) => TokenStorage());

final apiClientProvider = Provider((ref) => ApiClient(ref.watch(tokenStorageProvider)));

final authApiProvider = Provider((ref) => AuthApi(ref.watch(apiClientProvider).dio));

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  if (ref.watch(demoModeProvider)) return MockAuthRepository();
  return AuthRepositoryImpl(ref.watch(authApiProvider), ref.watch(tokenStorageProvider));
});

/// Holds the current authenticated user, or `null` when logged out.
/// Screens/router watch this to decide whether to show login or the app shell.
class AuthController extends AsyncNotifier<User?> {
  @override
  Future<User?> build() => ref.watch(authRepositoryProvider).currentUser();

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(authRepositoryProvider).login(email, password),
    );
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).logout();
    state = const AsyncData(null);
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, User?>(
  AuthController.new,
);
