import 'package:dio/dio.dart';
import '../models/community_models.dart';

class CommunityRemoteDataSource {
  final Dio _dio;

  CommunityRemoteDataSource(this._dio);

  Future<Map<String, dynamic>> getReports({int page = 1, int perPage = 20, String? category}) async {
    final response = await _dio.get(
      '/api/v1/community/reports',
      queryParameters: {
        'page': page,
        'per_page': perPage,
        if (category != null && category.isNotEmpty) 'category': category,
      },
    );
    return response.data;
  }

  Future<Map<String, dynamic>> getPatterns({int page = 1, int perPage = 50}) async {
    final response = await _dio.get(
      '/api/v1/community/patterns',
      queryParameters: {
        'page': page,
        'per_page': perPage,
      },
    );
    return response.data;
  }

  Future<CommunityStats> getStats() async {
    final response = await _dio.get('/api/v1/community/stats');
    return CommunityStats.fromJson(response.data['data'] as Map<String, dynamic>);
  }

  Future<Map<String, dynamic>> reportScam({
    required String content,
    required String category,
    String? url,
    String? description,
  }) async {
    final response = await _dio.post(
      '/api/v1/community/report',
      data: {
        'content': content,
        'category': category,
        if (url != null) 'url': url,
        if (description != null) 'description': description,
      },
    );
    return response.data;
  }

  Future<Map<String, dynamic>> voteOnReport(String reportId, bool isConfirmation) async {
    final response = await _dio.post(
      '/api/v1/community/report/$reportId/vote',
      data: {
        'is_confirmation': isConfirmation,
      },
    );
    return response.data;
  }
}
