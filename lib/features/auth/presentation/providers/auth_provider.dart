import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user.dart';

/// Auth state for managing user authentication
class AuthState {
  final User? user;
  final bool isLoading;
  final bool isAuthenticated;
  final String? error;

  const AuthState({
    this.user,
    this.isLoading = false,
    this.isAuthenticated = false,
    this.error,
  });

  AuthState copyWith({
    User? user,
    bool? isLoading,
    bool? isAuthenticated,
    String? error,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      error: error,
    );
  }
}

/// Auth notifier for managing authentication state
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  /// Mock login - In production, connect to real API
  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Mock user data
      final user = User(
        id: '1',
        email: email,
        name: 'Eco User',
        role: email.contains('student')
            ? UserRole.student
            : UserRole.publicUser,
        totalPoints: 1250,
        createdAt: DateTime.now(),
        schoolName: email.contains('student') ? 'Green Valley School' : null,
      );

      state = state.copyWith(
        user: user,
        isLoading: false,
        isAuthenticated: true,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to login. Please try again.',
      );
      return false;
    }
  }

  /// Mock registration
  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required UserRole role,
    String? schoolName,
    String? phone,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await Future.delayed(const Duration(seconds: 2));

      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        phone: phone,
        name: name,
        role: role,
        totalPoints: 0,
        createdAt: DateTime.now(),
        schoolName: schoolName,
      );

      state = state.copyWith(
        user: user,
        isLoading: false,
        isAuthenticated: true,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to register. Please try again.',
      );
      return false;
    }
  }

  /// Logout
  Future<void> logout() async {
    state = const AuthState();
  }

  /// Check if user is logged in (for splash screen)
  Future<bool> checkAuthStatus() async {
    state = state.copyWith(isLoading: true);

    try {
      await Future.delayed(const Duration(seconds: 1));
      // In production, check stored token and validate
      state = state.copyWith(isLoading: false);
      return state.isAuthenticated;
    } catch (e) {
      state = state.copyWith(isLoading: false);
      return false;
    }
  }
}

/// Provider for auth state
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

/// Provider for current user
final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authProvider).user;
});

/// Provider for checking if user is authenticated
final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).isAuthenticated;
});
