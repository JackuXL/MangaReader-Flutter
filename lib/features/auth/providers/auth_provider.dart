import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/network/models/auth.dart';
import '../repository/auth_repository.dart';

part 'auth_provider.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  FutureOr<AuthResponse?> build() async {
    final repository = ref.read(authRepositoryProvider);
    final user = await repository.getUser();
    
    if (user != null) {
      // Validate token is still valid
      final isValid = await repository.validateToken();
      if (!isValid) {
        // Token expired, clear session
        await repository.logout();
        return null;
      }
      return user;
    }
    
    // Fallback check token if user data missing but token exists (rare edge case)
    final token = await repository.getToken();
    if (token != null) {
      // Validate the token
      final isValid = await repository.validateToken();
      if (!isValid) {
        // Token expired, clear session
        await repository.logout();
        return null;
      }
      return const AuthResponse(username: 'User');
    }
    return null;
  }

  Future<void> login(String username, String password) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref.read(authRepositoryProvider).login(username, password);
    });
  }

  Future<void> register(String username, String password) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref
          .read(authRepositoryProvider)
          .register(username, password);
    });
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    await ref.read(authRepositoryProvider).logout();
    state = const AsyncValue.data(null);
  }
}
