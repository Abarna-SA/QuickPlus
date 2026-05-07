import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/scanner/data/models/scan_models.dart';
import '../../features/scanner/presentation/providers/scan_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/phishing_alert_popup.dart';

/// Clipboard monitor — watches clipboard for suspicious content
/// and shows popup alerts when phishing is detected
class ClipboardMonitor {
  Timer? _timer;
  String _lastClipboard = '';
  bool _isRunning = false;

  /// Start monitoring clipboard every 3 seconds
  void start(WidgetRef ref, BuildContext context) {
    if (_isRunning) return;
    _isRunning = true;

    _timer = Timer.periodic(const Duration(seconds: 3), (_) async {
      try {
        final data = await Clipboard.getData(Clipboard.kTextPlain);
        final text = data?.text?.trim() ?? '';

        // Skip if empty or same as last check
        if (text.isEmpty || text == _lastClipboard) return;
        _lastClipboard = text;

        // Only scan if text looks like it could be a message/URL (min 20 chars)
        if (text.length < 20) return;

        // Run quick local analysis
        final result = _quickAnalyze(text);

        // Show alert popup ONLY if suspicious or phishing
        if (result != null && context.mounted) {
          _showAlertPopup(context, ref, result, text);
        }
      } catch (_) {
        // Clipboard access may fail — silently ignore
      }
    });
  }

  /// Stop monitoring
  void stop() {
    _timer?.cancel();
    _timer = null;
    _isRunning = false;
  }

  bool get isRunning => _isRunning;

  /// Quick analysis — returns result only if SUSPICIOUS or PHISHING
  ScanResult? _quickAnalyze(String content) {
    final lower = content.toLowerCase();
    int score = 0;
    final indicators = <Indicator>[];

    // ── High severity keywords ──
    const highSeverity = [
      'verify your account', 'click here immediately',
      'account will be suspended', 'confirm your identity',
      'update your payment', 'credit card', 'password',
      'bank details', 'security alert', 'unauthorized',
      'won a prize', 'claim your reward', 'lottery',
      'nigerian prince', 'transfer funds', 'social security',
    ];

    for (final kw in highSeverity) {
      if (lower.contains(kw)) {
        score += 3;
        indicators.add(Indicator(type: 'HIGH_RISK', description: 'Contains: "$kw"', weight: 0.8));
      }
    }

    // ── India-specific scam patterns ──
    const indiaPatterns = [
      'kyc update', 'pan card', 'aadhaar', 'paytm',
      'google pay', 'phonepe', 'sbi', 'hdfc', 'icici',
      'income tax department', 'otp',
    ];

    for (final p in indiaPatterns) {
      if (lower.contains(p)) {
        score += 2;
        indicators.add(Indicator(type: 'INDIA_SCAM', description: 'India-specific scam pattern: "$p"', weight: 0.7));
      }
    }

    // ── Urgency ──
    const urgency = ['immediately', 'urgent', 'within 24 hours', 'act now', 'last chance', 'hurry'];
    for (final u in urgency) {
      if (lower.contains(u)) {
        score += 1;
        indicators.add(Indicator(type: 'URGENCY', description: 'Urgency language: "$u"', weight: 0.5));
      }
    }

    // ── Suspicious URLs ──
    if (RegExp(r'https?://\d+\.\d+\.\d+\.\d+').hasMatch(lower)) {
      score += 3;
      indicators.add(Indicator(type: 'IP_URL', description: 'URL uses IP address', weight: 0.9));
    }
    if (lower.contains('bit.ly/') || lower.contains('tinyurl.') || lower.contains('short.link/')) {
      score += 2;
      indicators.add(Indicator(type: 'URL_SHORTENER', description: 'Shortened URL detected', weight: 0.6));
    }

    // Only alert if score >= 3 (suspicious or phishing)
    if (score < 3) return null;

    final verdict = score >= 6 ? 'PHISHING' : 'SUSPICIOUS';
    final confidence = (score / (score + 2)).clamp(0.5, 0.95);

    return ScanResult(
      id: 'clipboard-${DateTime.now().millisecondsSinceEpoch}',
      content: content,
      verdict: verdict,
      confidence: confidence,
      scanTier: 'CLIPBOARD',
      indicators: indicators.take(5).toList(),
      scannedAt: DateTime.now(),
    );
  }

  /// Show the alert popup overlay
  void _showAlertPopup(BuildContext context, WidgetRef ref, ScanResult result, String text) {
    PhishingAlertPopup.show(
      context: context,
      result: result,
      onDismiss: () => Navigator.pop(context),
      onAction: () {
        Navigator.pop(context);
        // Add to scan history
        ref.read(scanProvider.notifier).addExternalResult(result);
      },
      actionLabel: 'Full Scan',
      actionIcon: Icons.search,
    );
  }
}

/// Global clipboard monitor singleton
final clipboardMonitor = ClipboardMonitor();
