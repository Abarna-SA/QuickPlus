import 'package:quickplus/features/community/data/datasources/community_remote_datasource.dart';
import 'package:quickplus/features/community/data/models/community_models.dart';

class CommunityRepository {
  final CommunityRemoteDataSource _dataSource;

  CommunityRepository(this._dataSource);

  Future<List<CommunityReport>> getReports({int page = 1, int perPage = 20, String? category}) async {
    final data = await _dataSource.getReports(page: page, perPage: perPage, category: category);
    final items = data['data'] as List<dynamic>;
    return items.map((e) => CommunityReport.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<PhishingPattern>> getPatterns({int page = 1, int perPage = 50}) async {
    final data = await _dataSource.getPatterns(page: page, perPage: perPage);
    final items = data['data'] as List<dynamic>;
    return items.map((e) => PhishingPattern.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<CommunityStats> getStats() async {
    return await _dataSource.getStats();
  }

  Future<void> reportScam({
    required String content,
    required String category,
    String? url,
    String? description,
  }) async {
    await _dataSource.reportScam(
      content: content,
      category: category,
      url: url,
      description: description,
    );
  }

  Future<void> voteOnReport(String reportId, bool isConfirmation) async {
    await _dataSource.voteOnReport(reportId, isConfirmation);
  }
}
