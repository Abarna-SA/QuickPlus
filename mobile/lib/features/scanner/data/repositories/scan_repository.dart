import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../datasources/scan_remote_datasource.dart';
import '../models/scan_models.dart';

final scanRepositoryProvider = Provider<ScanRepository>((ref) {
  return ScanRepository(ref.watch(scanRemoteDataSourceProvider));
});

class ScanRepository {
  final ScanRemoteDataSource _remote;

  ScanRepository(this._remote);

  Future<ScanResult> scanText(String content, {String source = 'MANUAL'}) {
    return _remote.scanText(ScanRequest(content: content, source: source));
  }

  Future<ScanResult> scanUrl(String url) {
    return _remote.scanUrl(url);
  }

  Future<ScanHistory> getHistory({int page = 1, int pageSize = 20}) {
    return _remote.getHistory(page: page, pageSize: pageSize);
  }

  Future<ScanResult> getResult(String id) {
    return _remote.getResult(id);
  }
}
