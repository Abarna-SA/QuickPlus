import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/auth_response.dart';
import '../../data/repositories/auth_repository.dart';

/// Generate a stable device ID for this app instance
String _generateDeviceId() {
  return 'flutter-${DateTime.now().microsecondsSinceEpoch}';
}

/// Auth state — tracks login status and current user
enum AuthStatus { initial, authenticated, unauthenticated, loading }

class AuthState {
  final AuthStatus status;
  final AuthUser? user;
  final String? error;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.error,
  });

  AuthState copyWith({AuthStatus? status, AuthUser? user, String? error}) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      error: error,
    );
  }

  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get isLoading => status == AuthStatus.loading;
}

/// Auth provider — manages authentication state with real API calls
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;

  AuthNotifier(this._repository)
      : super(const AuthState(status: AuthStatus.initial)) {
    _checkExistingSession();
  }

  /// Check for existing tokens on app launch
  Future<void> _checkExistingSession() async {
    final hasTokens = await _repository.hasTokens();
    if (hasTokens) {
      try {
        final profile = await _repository.getProfile();
        final data = profile['data'] ?? profile;
        state = state.copyWith(
          status: AuthStatus.authenticated,
          user: AuthUser(
            id: data['id'],
            email: data['email'],
            username: data['username'],
            role: data['role'],
            isEmailVerified: data['is_email_verified'] ?? false,
          ),
        );
      } catch (_) {
        // Token expired or invalid — try refreshing
        try {
          await _repository.refreshToken();
          final profile = await _repository.getProfile();
          final data2 = profile['data'] ?? profile;
          state = state.copyWith(
            status: AuthStatus.authenticated,
            user: AuthUser(
              id: data2['id'],
              email: data2['email'],
              username: data2['username'],
              role: data2['role'],
              isEmailVerified: data2['is_email_verified'] ?? false,
            ),
          );
        } catch (_) {
          // Refresh also failed — clear and go to login
          await _repository.clearTokens();
          state = state.copyWith(status: AuthStatus.unauthenticated);
        }
      }
    } else {
      state = state.copyWith(status: AuthStatus.unauthenticated);
    }
  }

  /// Login — uses real API (credentials pre-filled in login form)
  Future<bool> login(String email, String password) async {
    state = state.copyWith(status: AuthStatus.loading, error: null);

    // Client-side validation
    if (email.isEmpty || !email.contains('@')) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: 'Please enter a valid email',
      );
      return false;
    }
    if (password.length < 4) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: 'Password must be at least 4 characters',
      );
      return false;
    }

    try {
      final response = await _repository.login(LoginRequest(
        email: email,
        password: password,
        deviceId: _generateDeviceId(),
      ));

      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: response.user,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: _extractErrorMessage(e),
      );
      return false;
    }
  }

  /// Register with real API
  Future<bool> register(String email, String username, String password) async {
    state = state.copyWith(status: AuthStatus.loading, error: null);

    // Client-side validation
    if (email.isEmpty || !email.contains('@')) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: 'Please enter a valid email',
      );
      return false;
    }
    if (username.length < 3) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: 'Username must be at least 3 characters',
      );
      return false;
    }
    if (password.length < 8) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: 'Password must be at least 8 characters',
      );
      return false;
    }

    try {
      await _repository.register(RegisterRequest(
        email: email,
        username: username,
        password: password,
      ));

      // Auto-login after registration
      return await login(email, password);
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: _extractErrorMessage(e),
      );
      return false;
    }
  }

  /// Logout
  Future<void> logout() async {
    try {
      await _repository.logout();
    } catch (_) {
      // Ignore logout errors — clear local state regardless
    }
    state = const AuthState(status: AuthStatus.unauthenticated);
  }

  /// Verify email with OTP code
  Future<bool> verifyEmail(String code) async {
    try {
      await _repository.verifyEmail(code);
      if (state.user != null) {
        state = state.copyWith(
          user: AuthUser(
            id: state.user!.id,
            email: state.user!.email,
            username: state.user!.username,
            role: state.user!.role,
            isEmailVerified: true,
          ),
        );
      }
      return true;
    } catch (e) {
      state = state.copyWith(error: _extractErrorMessage(e));
      return false;
    }
  }

  /// Forgot password
  Future<bool> forgotPassword(String email) async {
    try {
      await _repository.forgotPassword(email);
      return true;
    } catch (e) {
      state = state.copyWith(error: _extractErrorMessage(e));
      return false;
    }
  }

  /// Reset password
  Future<bool> resetPassword(String email, String code, String newPassword) async {
    try {
      await _repository.resetPassword(email, code, newPassword);
      return true;
    } catch (e) {
      state = state.copyWith(error: _extractErrorMessage(e));
      return false;
    }
  }

  /// Update Profile Locally (For Avatar/Name Overrides)
  void updateLocalProfile({
    String? firstName,
    String? lastName,
    String? avatarPath,
  }) {
    if (state.user != null) {
      state = state.copyWith(
        user: state.user!.copyWith(
          firstName: firstName ?? state.user!.firstName,
          lastName: lastName ?? state.user!.lastName,
          avatarPath: avatarPath ?? state.user!.avatarPath,
        ),
      );
    }
  }

  /// Extract error message from exception
  String _extractErrorMessage(dynamic error) {
    // 1. First, attempt to extract clean API responses if it's a DioException
    if (error.runtimeType.toString().contains('DioException')) {
      try {
        final dioError = error;
        final data = dioError.response?.data;
        if (data != null && data is Map<String, dynamic>) {
          // Standard FastAPI detail format structure
          if (data['detail'] is Map<String, dynamic> && data['detail']['message'] != null) {
            return data['detail']['message'].toString();
          }
          if (data['detail'] is String) {
            return data['detail'].toString();
          }
          // Alternative generic message payload
          if (data['message'] != null) {
            return data['message'].toString();
          }
        }
      } catch (_) {
        // Fall back to string parsing if strict parsing fails
      }
    }

    final errorStr = error.toString();
    
    // 2. Fallback explicit keyword matching
    if (errorStr.contains('INVALID_CREDENTIALS') || errorStr.contains('Invalid email or password')) {
      return 'Invalid email or password';
    }
    if (errorStr.contains('ALREADY_EXISTS')) {
      return 'Email or username is already registered';
    }
    if (errorStr.contains('ACCOUNT_LOCKED')) {
      return 'Account is temporarily locked. Please try again later.';
    }
    if (errorStr.contains('INVALID_CODE')) {
      return 'Invalid or expired verification code';
    }
    
    if (errorStr.contains('connection timeout')) {
      return 'Connection timed out. Check if the server is running and your phone is on the same Wi-Fi.';
    }
    
    if (errorStr.contains('Connection refused') ||
        errorStr.contains('SocketException') ||
        errorStr.contains('Network is unreachable')) {
      return 'Network error: Cannot reach the backend. Ensure your laptop firewall allows port 8000 and the IP is correct.';
    }
    
    // 3. Last resort - return generic readable error to prevent huge text overflow
    try {
      if (errorStr.contains('DioException') || errorStr.length > 150) {
        return 'An unexpected communication error occurred. Please try again.';
      }
    } catch (_) {}

    return errorStr;
  }
}
/// Provider instance
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.watch(authRepositoryProvider));
});
