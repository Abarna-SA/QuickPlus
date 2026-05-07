import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../datasources/auth_remote_datasource.dart';
import '../models/auth_response.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(authRemoteDataSourceProvider));
});

class AuthRepository {
  final AuthRemoteDataSource _remote;
  final _storage = const FlutterSecureStorage();

  AuthRepository(this._remote);

  // ── Token Storage ──

  Future<void> saveTokens(String accessToken, String refreshToken) async {
    await _storage.write(key: 'access_token', value: accessToken);
    await _storage.write(key: 'refresh_token', value: refreshToken);
  }

  Future<String?> getAccessToken() => _storage.read(key: 'access_token');
  Future<String?> getRefreshToken() => _storage.read(key: 'refresh_token');

  Future<void> clearTokens() async {
    await _storage.delete(key: 'access_token');
    await _storage.delete(key: 'refresh_token');
  }

  Future<bool> hasTokens() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }

  // ── Auth API ──

  Future<AuthResponse> login(LoginRequest request) async {
    final response = await _remote.login(request);
    await saveTokens(response.accessToken, response.refreshToken);
    return response;
  }

  Future<Map<String, dynamic>> register(RegisterRequest request) async {
    return await _remote.register(request);
  }

  Future<AuthResponse> refreshToken() async {
    final token = await getRefreshToken();
    if (token == null) throw Exception('No refresh token');
    final response = await _remote.refreshToken(token);
    await saveTokens(response.accessToken, response.refreshToken);
    return response;
  }

  Future<void> logout() async {
    final token = await getRefreshToken();
    if (token != null) {
      try {
        await _remote.logout(token);
      } catch (_) {
        // Ignore — clear local tokens regardless
      }
    }
    await clearTokens();
  }

  Future<void> verifyEmail(String code) => _remote.verifyEmail(code);
  Future<void> forgotPassword(String email) => _remote.forgotPassword(email);
  Future<void> resetPassword(String email, String code, String newPassword) =>
      _remote.resetPassword(email, code, newPassword);
  Future<Map<String, dynamic>> getProfile() => _remote.getProfile();
}
