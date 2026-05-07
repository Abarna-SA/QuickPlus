import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../features/scanner/data/models/scan_models.dart';
import '../../features/scanner/presentation/providers/scan_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/phishing_alert_popup.dart';

/// Flutter bridge for Android NotificationListenerService
/// Listens to notifications from WhatsApp, SMS, Facebook, etc.
/// and shows phishing alert popups in real-time
class NotificationScannerService {
  static const _methodChannel = MethodChannel('com.quickplus/notification_listener');
  static const _eventChannel = EventChannel('com.quickplus/notification_events');

  StreamSubscription? _subscription;
  bool _isListening = false;
  BuildContext? _context;
  WidgetRef? _ref;

  /// Check if notification access permission is granted
  Future<bool> isPermissionGranted() async {
    try {
      return await _methodChannel.invokeMethod<bool>('isPermissionGranted') ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Open Android settings to grant notification access
  Future<void> requestPermission() async {
    try {
      await _methodChannel.invokeMethod('requestPermission');
    } catch (_) {}
  }

  /// Check if "Draw over other apps" permission is granted
  Future<bool> isOverlayPermissionGranted() async {
    try {
      return await _methodChannel.invokeMethod<bool>('isOverlayPermissionGranted') ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Open Android settings to grant overlay permission
  Future<void> requestOverlayPermission() async {
    try {
      await _methodChannel.invokeMethod('requestOverlayPermission');
    } catch (_) {}
  }

  /// Check if notification listener service is running
  Future<bool> isServiceRunning() async {
    try {
      return await _methodChannel.invokeMethod<bool>('isServiceRunning') ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Start listening for notifications
  void startListening(BuildContext context, WidgetRef ref) {
    if (_isListening) return;
    _context = context;
    _ref = ref;
    _isListening = true;

    _subscription = _eventChannel.receiveBroadcastStream().listen(
      (event) {
        if (event is Map) {
          final appName = event['appName'] as String? ?? 'Unknown';
          final content = event['content'] as String? ?? '';
          final packageName = event['packageName'] as String? ?? '';

          // Run phishing analysis on the notification content
          _analyzeAndAlert(appName, content, packageName);
        }
      },
      onError: (error) {
        debugPrint('[PhishGuard] Event channel error: $error');
      },
    );
  }

  /// Stop listening
  void stopListening() {
    _subscription?.cancel();
    _subscription = null;
    _isListening = false;
  }

  bool get isListening => _isListening;

  /// Analyze notification text and show alert if phishing detected
  void _analyzeAndAlert(String appName, String content, String packageName) {
    final lower = content.toLowerCase();
    int score = 0;
    final indicators = <Indicator>[];

    // ── High severity: phishing keywords ──
    const highRisk = [
      'verify your account', 'click here immediately',
      'account will be suspended', 'confirm your identity',
      'update your payment', 'credit card', 'bank details',
      'security alert', 'unauthorized', 'won a prize',
      'claim your reward', 'lottery', 'transfer funds',
    ];
    for (final kw in highRisk) {
      if (lower.contains(kw)) {
        score += 3;
        indicators.add(Indicator(type: 'HIGH_RISK', description: 'Contains: "$kw"', weight: 0.8));
      }
    }

    // ── India-specific scam patterns ──
    const india = [
      'kyc update', 'pan card', 'aadhaar', 'paytm kyc',
      'google pay', 'phonepe', 'sbi', 'hdfc', 'icici',
      'income tax', 'otp', 'upi',
    ];
    for (final p in india) {
      if (lower.contains(p)) {
        score += 2;
        indicators.add(Indicator(type: 'INDIA_SCAM', description: 'India scam pattern: "$p"', weight: 0.7));
      }
    }

    // ── Urgency language ──
    const urgency = ['immediately', 'urgent', 'within 24 hours', 'act now', 'last chance', 'hurry', 'asap'];
    for (final u in urgency) {
      if (lower.contains(u)) {
        score += 1;
        indicators.add(Indicator(type: 'URGENCY', description: 'Urgency: "$u"', weight: 0.5));
      }
    }

    // ── Suspicious URLs ──
    if (RegExp(r'https?://\d+\.\d+\.\d+\.\d+').hasMatch(lower)) {
      score += 3;
      indicators.add(Indicator(type: 'IP_URL', description: 'URL uses raw IP address', weight: 0.9));
    }
    if (lower.contains('bit.ly/') || lower.contains('tinyurl.') || lower.contains('short.link/')) {
      score += 2;
      indicators.add(Indicator(type: 'SHORTENED_URL', description: 'Shortened URL hiding destination', weight: 0.6));
    }

    // ── Personal info requests ──
    const personalInfo = ['password', 'pin number', 'cvv', 'card number', 'social security'];
    for (final p in personalInfo) {
      if (lower.contains(p)) {
        score += 3;
        indicators.add(Indicator(type: 'INFO_REQUEST', description: 'Asks for: "$p"', weight: 0.9));
      }
    }

    // Only alert if suspicious or phishing (score >= 3)
    if (score < 3) return;

    final verdict = score >= 6 ? 'PHISHING' : 'SUSPICIOUS';
    final confidence = (score / (score + 2)).clamp(0.5, 0.95);

    final result = ScanResult(
      id: const Uuid().v4(),
      content: content,
      verdict: verdict,
      confidence: confidence,
      scanTier: 'NOTIFICATION',
      indicators: indicators.take(5).toList(),
      scannedAt: DateTime.now(),
    );

    // Show the popup alert
    if (_context != null && _context!.mounted) {
      _showNotificationAlert(_context!, appName, result);
    }

    // Add to scan history
    _ref?.read(scanProvider.notifier).addExternalResult(result);
  }

  /// Show phishing alert popup from notification
  void _showNotificationAlert(BuildContext context, String appName, ScanResult result) {
    // Get app icon
    final appIcon = _getAppIcon(appName);

    PhishingAlertPopup.show(
      context: context,
      result: result,
      appName: appName,
      appIcon: appIcon,
      onDismiss: () => Navigator.pop(context),
      onAction: () {
        Navigator.pop(context);
        // TODO: Navigate to full scan detail
      },
      actionLabel: 'View Details',
      actionIcon: Icons.shield,
    );
  }

  /// Get Material icon for source app
  IconData _getAppIcon(String appName) {
    switch (appName) {
      case 'WhatsApp':
      case 'WhatsApp Business':
        return Icons.chat;
      case 'Messenger':
        return Icons.message;
      case 'Facebook':
        return Icons.facebook;
      case 'Instagram':
        return Icons.camera_alt;
      case 'Telegram':
        return Icons.send;
      case 'Messages':
      case 'SMS':
        return Icons.sms;
      case 'Gmail':
      case 'Outlook':
        return Icons.email;
      case 'X (Twitter)':
        return Icons.tag;
      default:
        return Icons.notifications;
    }
  }
}

/// Global singleton
final notificationScanner = NotificationScannerService();
