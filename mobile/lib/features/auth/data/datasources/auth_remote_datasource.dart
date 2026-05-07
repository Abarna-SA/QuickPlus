import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/api_config.dart';
import '../../../../core/network/api_client.dart';
import '../models/auth_response.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSource(ref.watch(dioProvider));
});

class AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSource(this._dio);

  Future<AuthResponse> login(LoginRequest request) async {
    final response = await _dio.post(
      ApiConfig.login,
      data: request.toJson(),
    );
    return AuthResponse.fromJson(response.data['data']);
  }

  Future<Map<String, dynamic>> register(RegisterRequest request) async {
    final response = await _dio.post(
      ApiConfig.register,
      data: request.toJson(),
    );
    return response.data['data'];
  }

  Future<AuthResponse> refreshToken(String refreshToken) async {
    final response = await _dio.post(
      ApiConfig.refresh,
      data: {'refresh_token': refreshToken},
    );
    return AuthResponse.fromJson(response.data['data']);
  }

  Future<void> logout(String refreshToken) async {
    await _dio.post(
      ApiConfig.logout,
      data: {'refresh_token': refreshToken},
    );
  }

  Future<void> verifyEmail(String code) async {
    await _dio.post(
      ApiConfig.verifyEmail,
      data: {'code': code},
    );
  }

  Future<void> forgotPassword(String email) async {
    await _dio.post(
      ApiConfig.forgotPassword,
      data: {'email': email},
    );
  }

  Future<void> resetPassword(String email, String code, String newPassword) async {
    await _dio.post(
      ApiConfig.resetPassword,
      data: {
        'email': email,
        'code': code,
        'new_password': newPassword,
      },
    );
  }

  Future<Map<String, dynamic>> getProfile() async {
    final response = await _dio.get(ApiConfig.userProfile);
    return response.data['data'];
  }
}
