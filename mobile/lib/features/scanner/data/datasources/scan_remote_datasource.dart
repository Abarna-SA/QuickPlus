import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/api_config.dart';
import '../../../../core/network/api_client.dart';
import '../models/scan_models.dart';

final scanRemoteDataSourceProvider = Provider<ScanRemoteDataSource>((ref) {
  return ScanRemoteDataSource(ref.watch(dioProvider));
});

class ScanRemoteDataSource {
  final Dio _dio;

  ScanRemoteDataSource(this._dio);

  Future<ScanResult> scanText(ScanRequest request) async {
    final response = await _dio.post(
      ApiConfig.scanText,
      data: request.toJson(),
    );
    return ScanResult.fromJson(response.data['data']);
  }

  Future<ScanResult> scanUrl(String url) async {
    final response = await _dio.post(
      ApiConfig.scanUrl,
      data: {'url': url},
    );
    return ScanResult.fromJson(response.data['data']);
  }

  Future<ScanHistory> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _dio.get(
      ApiConfig.scanHistory,
      queryParameters: {'page': page, 'page_size': pageSize},
    );
    return ScanHistory.fromJson(response.data);
  }

  Future<ScanResult> getResult(String id) async {
    final response = await _dio.get(ApiConfig.scanResult(id));
    return ScanResult.fromJson(response.data['data']);
  }
}
