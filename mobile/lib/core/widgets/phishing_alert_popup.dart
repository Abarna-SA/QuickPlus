import 'dart:ui';
import 'package:flutter/material.dart';

import '../../features/scanner/data/models/scan_models.dart';
import '../theme/app_colors.dart';

class PhishingAlertPopup extends StatefulWidget {
  final ScanResult result;
  final String? appName;
  final IconData? appIcon;
  final VoidCallback onDismiss;
  final VoidCallback onAction;
  final String actionLabel;
  final IconData actionIcon;

  const PhishingAlertPopup({
    super.key,
    required this.result,
    this.appName,
    this.appIcon,
    required this.onDismiss,
    required this.onAction,
    required this.actionLabel,
    required this.actionIcon,
  });

  static Future<void> show({
    required BuildContext context,
    required ScanResult result,
    String? appName,
    IconData? appIcon,
    required VoidCallback onDismiss,
    required VoidCallback onAction,
    required String actionLabel,
    required IconData actionIcon,
  }) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      barrierDismissible: false,
      builder: (ctx) => PhishingAlertPopup(
        result: result,
        appName: appName,
        appIcon: appIcon,
        onDismiss: onDismiss,
        onAction: onAction,
        actionLabel: actionLabel,
        actionIcon: actionIcon,
      ),
    );
  }

  @override
  State<PhishingAlertPopup> createState() => _PhishingAlertPopupState();
}

class _PhishingAlertPopupState extends State<PhishingAlertPopup>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    final isPhishing = widget.result.verdict == 'PHISHING';
    
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    if (isPhishing) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isPhishing = widget.result.verdict == 'PHISHING';
    final color = AppColors.verdictColor(widget.result.verdict, isDark: isDark);
    final bgColor = AppColors.verdictBackground(widget.result.verdict, isDark: isDark);
    final icon = isPhishing ? Icons.dangerous_rounded : Icons.warning_amber_rounded;

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.2),
                blurRadius: 30,
                spreadRadius: 5,
                offset: const Offset(0, 10),
              ),
            ],
            border: Border.all(
              color: color.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // HEADER (Pulsing Icon + App Source)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 32, bottom: 24, left: 24, right: 24),
                decoration: BoxDecoration(
                  color: bgColor.withValues(alpha: isDark ? 0.3 : 0.5),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Column(
                  children: [
                    ScaleTransition(
                      scale: _pulseAnimation,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: color.withValues(alpha: 0.3),
                            width: 2,
                          ),
                        ),
                        child: Icon(icon, color: color, size: 56),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (widget.appName != null) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (widget.appIcon != null) ...[
                              Icon(widget.appIcon, size: 16, color: theme.colorScheme.onSurfaceVariant),
                              const SizedBox(width: 6),
                            ],
                            Text(
                              widget.appName!,
                              style: theme.textTheme.labelMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // BODY CONTENT
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        isPhishing ? 'Phishing Detected!' : 'Suspicious Message',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: color,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    if (widget.appName != null) ...[
                      const SizedBox(height: 8),
                      Center(
                        child: Text(
                          'A message intercepted from ${widget.appName} triggered our security detector.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),

                    // THREAT PROGRESS
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: theme.colorScheme.outlineVariant, width: 0.5),
                      ),
                      child: Row(
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 56,
                                height: 56,
                                child: CircularProgressIndicator(
                                  value: widget.result.confidence,
                                  backgroundColor: color.withValues(alpha: 0.1),
                                  valueColor: AlwaysStoppedAnimation(color),
                                  strokeWidth: 6,
                                  strokeCap: StrokeCap.round,
                                ),
                              ),
                              Text(
                                '${(widget.result.confidence * 100).toInt()}%',
                                style: TextStyle(
                                  color: theme.colorScheme.onSurface,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Threat Confidence',
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  isPhishing
                                      ? 'High probability of malicious intent.'
                                      : 'Potential social engineering observed.',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurface,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // MESSAGE PREVIEW
                    Text(
                      'Intercepted Content',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF111827) : const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                      ),
                      child: Text(
                        widget.result.content.length > 120
                            ? '${widget.result.content.substring(0, 120)}...'
                            : widget.result.content,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface,
                          height: 1.5,
                          fontStyle: FontStyle.italic,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // INDICATORS
                    if (widget.result.indicators.isNotEmpty) ...[
                      Text(
                        'Key Indicators',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...widget.result.indicators.take(3).map((i) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Icon(Icons.emergency_rounded, size: 12, color: color),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    i.description,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurface,
                                      height: 1.4,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          )),
                    ],
                  ],
                ),
              ),

              // ACTIONS
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: widget.onDismiss,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          side: BorderSide(color: theme.colorScheme.outlineVariant),
                          foregroundColor: theme.colorScheme.onSurface,
                        ),
                        child: const Text('Dismiss', style: TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: widget.onAction,
                        icon: Icon(widget.actionIcon, size: 18),
                        label: Text(widget.actionLabel, style: const TextStyle(fontWeight: FontWeight.w600)),
                        style: FilledButton.styleFrom(
                          backgroundColor: color,
                          foregroundColor: isDark && widget.result.verdict == 'SUSPICIOUS' 
                              ? Colors.black 
                              : Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
