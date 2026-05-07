import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:quickplus/core/network/api_client.dart';
import 'package:quickplus/features/community/data/datasources/community_remote_datasource.dart';
import 'package:quickplus/features/community/data/models/community_models.dart';
import 'package:quickplus/features/community/data/repositories/community_repository.dart';

final communityDataSourceProvider = Provider<CommunityRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return CommunityRemoteDataSource(dio);
});

final communityRepositoryProvider = Provider<CommunityRepository>((ref) {
  final dataSource = ref.watch(communityDataSourceProvider);
  return CommunityRepository(dataSource);
});

final communityStatsProvider = FutureProvider<CommunityStats>((ref) async {
  final repository = ref.watch(communityRepositoryProvider);
  return repository.getStats();
});

final communityReportsProvider = FutureProvider.family<List<CommunityReport>, String?>((ref, category) async {
  final repository = ref.watch(communityRepositoryProvider);
  return repository.getReports(category: category);
});

class CommunityReportsNotifier extends StateNotifier<AsyncValue<List<CommunityReport>>> {
  final CommunityRepository _repository;
  String? _currentCategory;

  CommunityReportsNotifier(this._repository) : super(const AsyncValue.loading()) {
    fetchReports();
  }

  Future<void> fetchReports({String? category}) async {
    _currentCategory = category;
    state = const AsyncValue.loading();
    try {
      final reports = await _repository.getReports(category: category);
      state = AsyncValue.data(reports);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> refresh() async {
    await fetchReports(category: _currentCategory);
  }

  Future<void> submitReport({
    required String content,
    required String category,
    String? url,
    String? description,
  }) async {
    try {
      await _repository.reportScam(
        content: content,
        category: category,
        url: url,
        description: description,
      );
      await refresh(); // Refresh list to show new report
    } catch (e) {
      if (e is DioException && e.response?.statusCode == 409) {
        throw Exception('You have already reported this exact scam.');
      }
      throw Exception('Failed to submit report. Please try again.');
    }
  }

  Future<void> voteOnReport(String reportId, bool isConfirmation) async {
    try {
      await _repository.voteOnReport(reportId, isConfirmation);
      await refresh();
    } catch (e) {
      if (e is DioException && e.response?.statusCode == 409) {
        throw Exception('You have already voted on this report.');
      }
      throw Exception('Failed to cast vote.');
    }
  }
}

final communityReportsNotifierProvider = StateNotifierProvider<CommunityReportsNotifier, AsyncValue<List<CommunityReport>>>((ref) {
  final repository = ref.watch(communityRepositoryProvider);
  return CommunityReportsNotifier(repository);
});
