import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' as appwrite_models;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/appwrite_service.dart';

final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<appwrite_models.User?>>((ref) {
  final account = ref.read(appwriteAccountProvider);
  return AuthNotifier(account);
});

class AuthNotifier extends StateNotifier<AsyncValue<appwrite_models.User?>> {
  final Account _account;

  AuthNotifier(this._account) : super(const AsyncValue.loading()) {
    checkAuth();
  }

  /// Initial check to see if user is already logged in
  Future<void> checkAuth() async {
    try {
      final user = await _account.get();
      state = AsyncValue.data(user);
    } catch (e) {
      // AppwriteException likely means no session exists
      state = const AsyncValue.data(null);
    }
  }

  /// Start Email/Password session (Login)
  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      await _account.createEmailPasswordSession(email: email, password: password);
      final user = await _account.get();
      state = AsyncValue.data(user);
    } catch (e, stackTrace) {
      // Rethrow to let the UI show a snackbar before restoring prior null state
      state = const AsyncValue.data(null);
      throw e;
    }
  }

  /// Create user and immediately log in (Signup)
  Future<void> register(String name, String email, String password) async {
    state = const AsyncValue.loading();
    try {
      await _account.create(userId: ID.unique(), email: email, password: password, name: name);
      await _account.createEmailPasswordSession(email: email, password: password);
      final user = await _account.get();
      state = AsyncValue.data(user);
    } catch (e, stackTrace) {
      state = const AsyncValue.data(null);
      throw e;
    }
  }

  /// Logout gracefully
  Future<void> logout() async {
    final oldState = state;
    state = const AsyncValue.loading();
    try {
      await _account.deleteSession(sessionId: 'current');
      state = const AsyncValue.data(null);
    } catch (e) {
      state = oldState; // restore if fail
      throw e;
    }
  }
}
