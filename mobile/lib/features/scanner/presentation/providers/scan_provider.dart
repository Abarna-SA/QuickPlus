import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/scan_models.dart';
import '../../data/repositories/scan_repository.dart';

/// Scanner state
class ScanState {
  final bool isScanning;
  final ScanResult? lastResult;
  final List<ScanResult> history;
  final String? error;
  final bool isLoadingHistory;
  final int totalScans;
  final int currentPage;

  const ScanState({
    this.isScanning = false,
    this.lastResult,
    this.history = const [],
    this.error,
    this.isLoadingHistory = false,
    this.totalScans = 0,
    this.currentPage = 1,
  });

  ScanState copyWith({
    bool? isScanning,
    ScanResult? lastResult,
    List<ScanResult>? history,
    String? error,
    bool? isLoadingHistory,
    int? totalScans,
    int? currentPage,
  }) {
    return ScanState(
      isScanning: isScanning ?? this.isScanning,
      lastResult: lastResult ?? this.lastResult,
      history: history ?? this.history,
      error: error,
      isLoadingHistory: isLoadingHistory ?? this.isLoadingHistory,
      totalScans: totalScans ?? this.totalScans,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  bool get hasMore => history.length < totalScans;
}

/// Scanner provider — sends scans to backend API, loads history with pagination
class ScanNotifier extends StateNotifier<ScanState> {
  final ScanRepository _repository;

  ScanNotifier(this._repository) : super(const ScanState());

  /// Check if text is a URL
  bool _isUrl(String text) {
    final uri = Uri.tryParse(text);
    return uri != null && (uri.isScheme('http') || uri.isScheme('https')) && uri.host.isNotEmpty;
  }

  /// Scan text or URL for phishing via backend API
  Future<ScanResult?> scanText(String content, {String source = 'MANUAL'}) async {
    if (content.trim().isEmpty) {
      state = state.copyWith(error: 'Please enter text to scan');
      return null;
    }

    state = state.copyWith(isScanning: true, error: null);

    try {
      ScanResult result;
      final text = content.trim();
      if (_isUrl(text)) {
        result = await _repository.scanUrl(text);
      } else {
        result = await _repository.scanText(text, source: source);
      }
      state = state.copyWith(
        isScanning: false,
        lastResult: result,
        history: [result, ...state.history],
        totalScans: state.totalScans + 1,
      );
      return result;
    } catch (e) {
      // If backend is unavailable, fall back to basic local analysis
      if (_isNetworkError(e)) {
        final localResult = _localFallbackScan(content);
        state = state.copyWith(
          isScanning: false,
          lastResult: localResult,
          history: [localResult, ...state.history],
          error: 'Scanned offline — connect to server for full analysis',
        );
        return localResult;
      }

      state = state.copyWith(
        isScanning: false,
        error: _extractErrorMessage(e),
      );
      return null;
    }
  }

  /// Load scan history from backend with pagination
  Future<void> loadHistory({int page = 1}) async {
    state = state.copyWith(isLoadingHistory: true, error: null);

    try {
      final historyResponse = await _repository.getHistory(page: page);
      state = state.copyWith(
        isLoadingHistory: false,
        history: page == 1 ? historyResponse.scans : [...state.history, ...historyResponse.scans],
        totalScans: historyResponse.total,
        currentPage: page,
      );
    } catch (e) {
      state = state.copyWith(
        isLoadingHistory: false,
        error: _isNetworkError(e) ? 'Cannot load history offline' : _extractErrorMessage(e),
      );
    }
  }

  /// Load next page of history
  Future<void> loadMoreHistory() async {
    if (!state.hasMore || state.isLoadingHistory) return;
    await loadHistory(page: state.currentPage + 1);
  }

  /// Add result from clipboard monitor or notification scanner
  void addExternalResult(ScanResult result) {
    state = state.copyWith(
      lastResult: result,
      history: [result, ...state.history],
    );
  }

  /// Clear last result
  void clearResult() {
    state = state.copyWith(lastResult: null);
  }

  /// Lightweight offline fallback — basic urgency/URL checks only
  ScanResult _localFallbackScan(String content) {
    final lower = content.toLowerCase();
    final indicators = <Indicator>[];

    // Basic urgency check
    final urgencyWords = ['urgent', 'immediately', 'act now', 'expire', 'last chance'];
    if (urgencyWords.any((w) => lower.contains(w))) {
      indicators.add(const Indicator(
        type: 'URGENCY_LANGUAGE',
        description: 'Uses urgency language (offline check)',
        weight: 0.3,
      ));
    }

    // Basic URL check
    final urlRegex = RegExp(r'https?://[^\s]+', caseSensitive: false);
    if (urlRegex.hasMatch(content)) {
      final urls = urlRegex.allMatches(content);
      for (final match in urls) {
        final url = match.group(0)!.toLowerCase();
        if (RegExp(r'https?://\d+\.\d+\.\d+\.\d+').hasMatch(url)) {
          indicators.add(const Indicator(
            type: 'IP_URL',
            description: 'URL uses IP address (offline check)',
            weight: 0.5,
          ));
        }
      }
    }

    final verdict = indicators.isEmpty ? 'SAFE' : (indicators.length >= 2 ? 'PHISHING' : 'SUSPICIOUS');
    final confidence = indicators.isEmpty ? 0.4 : 0.6;

    return ScanResult(
      id: 'offline-${DateTime.now().millisecondsSinceEpoch}',
      content: content,
      verdict: verdict,
      confidence: confidence,
      scanTier: 'LOCAL',
      indicators: indicators,
      scannedAt: DateTime.now(),
    );
  }

  bool _isNetworkError(dynamic error) {
    final msg = error.toString();
    return msg.contains('Connection refused') ||
        msg.contains('SocketException') ||
        msg.contains('Connection timed out') ||
        msg.contains('Network is unreachable');
  }

  String _extractErrorMessage(dynamic error) {
    final msg = error.toString();
    if (msg.contains('UNAUTHORIZED') || msg.contains('401')) {
      return 'Please log in to scan';
    }
    if (msg.contains('429') || msg.contains('RATE_LIMIT')) {
      return 'Too many scans — please wait a moment';
    }
    return 'Scan failed. Please try again.';
  }
}

final scanProvider = StateNotifierProvider<ScanNotifier, ScanState>((ref) {
  return ScanNotifier(ref.watch(scanRepositoryProvider));
});
