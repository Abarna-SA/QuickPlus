/// Quick+ API Configuration — uses EnvConfig for base URL
import 'env_config.dart';

class ApiConfig {
  ApiConfig._();

  static String get baseUrl => EnvConfig.baseUrl;
  static const String apiPrefix = '/api/v1';

  // ── Auth Endpoints ──
  static const String login = '$apiPrefix/auth/login';
  static const String register = '$apiPrefix/auth/register';
  static const String refresh = '$apiPrefix/auth/refresh';
  static const String logout = '$apiPrefix/auth/logout';
  static const String verifyEmail = '$apiPrefix/auth/verify-email';
  static const String forgotPassword = '$apiPrefix/auth/forgot-password';
  static const String resetPassword = '$apiPrefix/auth/reset-password';

  // ── Scanner Endpoints ──
  static const String scanText = '$apiPrefix/scan/text';
  static const String scanUrl = '$apiPrefix/scan/url';
  static const String scanHistory = '$apiPrefix/scan/history';
  static String scanResult(String id) => '$apiPrefix/scan/result/$id';

  // ── Community Endpoints ──
  static const String communityReport = '$apiPrefix/community/report';
  static const String communityReports = '$apiPrefix/community/reports';
  static const String communityPatterns = '$apiPrefix/community/patterns';
  static const String communitySync = '$apiPrefix/community/patterns/sync';
  static const String communityStats = '$apiPrefix/community/stats';
  static String communityVote(String id) => '$apiPrefix/community/report/$id/vote';

  // ── User Endpoints ──
  static const String userProfile = '$apiPrefix/users/me';
  static const String userSessions = '$apiPrefix/users/me/sessions';
  static const String changePassword = '$apiPrefix/users/me/change-password';
}
