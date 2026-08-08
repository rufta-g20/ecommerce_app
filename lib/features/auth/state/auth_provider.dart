import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/api/api_client.dart';
import '../../../core/services/storage_service.dart';
import '../data/auth_repository.dart';
import '../data/user_model.dart';

// 1. Dependency Injection Providers
final apiClientProvider = Provider((ref) => ApiClient());

// storageServiceProvider will be overridden in main.dart
final storageServiceProvider = Provider<StorageService>((ref) {
  throw UnimplementedError();
});

final authRepositoryProvider = Provider((ref) {
  return AuthRepository(ref.watch(apiClientProvider));
});

// 2. Base Auth State Hierarchy
abstract class AuthState {
  UserModel? get user => null;
  bool get isLoading => false;
  String? get errorMessage => null;
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {
  @override
  bool get isLoading => true;
}

class AuthAuthenticated extends AuthState {
  @override
  final UserModel user;

  AuthAuthenticated(this.user);
}

class AuthUnauthenticated extends AuthState {
  final String? message;

  AuthUnauthenticated({this.message});

  @override
  String? get errorMessage => message;
}

// 3. Auth Notifier with Storage Integration & User Fetching
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;
  final StorageService _storage;

  AuthNotifier(this._repository, this._storage) : super(AuthInitial()) {
    _checkInitialAuthState();
  }

  // Auto-login on startup if token and user ID exist
  Future<void> _checkInitialAuthState() async {
    final token = _storage.getToken();
    final userId = _storage.getUserId();

    if (token != null && userId != null) {
      state = AuthLoading();
      try {
        final user = await _repository.getUserProfile(userId);
        state = AuthAuthenticated(user);
      } catch (e) {
        await _storage.clearAuth();
        state = AuthUnauthenticated();
      }
    } else {
      state = AuthUnauthenticated();
    }
  }

  // Login action
  Future<bool> login(String username, String password) async {
    state = AuthLoading();

    try {
      final token = await _repository.login(username, password);

      // Default user ID for FakeStoreAPI
      const userId = 1;

      // Save credentials locally
      await _storage.saveToken(token);
      await _storage.saveUserId(userId);

      // Fetch user profile
      final user = await _repository.getUserProfile(userId);
      state = AuthAuthenticated(user);
      return true;
    } catch (e) {
      state = AuthUnauthenticated(message: e.toString());
      return false;
    }
  }

  // Logout action
  Future<void> logout() async {
    await _storage.clearAuth();
    state = AuthUnauthenticated();
  }
}

// 4. Global Auth StateNotifierProvider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    ref.watch(authRepositoryProvider),
    ref.watch(storageServiceProvider),
  );
});
