import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/scan_models.dart';
import '../providers/scan_provider.dart';

class ScanResultScreen extends ConsumerWidget {
  final String scanId;

  const ScanResultScreen({super.key, required this.scanId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final scan = ref.watch(scanProvider);

    // Find result in history or last result
    ScanResult? result;
    if (scan.lastResult?.id == scanId) {
      result = scan.lastResult;
    } else {
      for (final r in scan.history) {
        if (r.id == scanId) {
          result = r;
          break;
        }
      }
    }

    if (result == null) {
      return Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          title: const Text('Scan Result'),
          backgroundColor: theme.scaffoldBackgroundColor,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final safeResult = result;
    final color = AppColors.verdictColor(safeResult.verdict, isDark: isDark);
    final bgColor = AppColors.verdictBackground(safeResult.verdict, isDark: isDark);
    final confidence = (safeResult.confidence * 100).toInt();
    final icon = safeResult.verdict == 'SAFE'
        ? Icons.verified_user_rounded
        : result.verdict == 'SUSPICIOUS'
            ? Icons.warning_rounded
            : Icons.gpp_bad_rounded;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      // ── Advanced Threat Dashboard App Bar ──
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 64,
        titleSpacing: 0,
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: theme.colorScheme.onSurface, size: 20),
          onPressed: () => context.pop(),
        ),
        centerTitle: true,
        title: Text(
          'THREAT INTELLIGENCE',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w900,
            letterSpacing: 2.0,
            color: theme.colorScheme.onSurface,
            fontFamily: 'Courier', 
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.share_rounded, color: theme.colorScheme.onSurface, size: 22),
            onPressed: () {}, 
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── SECURITY ALERT HEADER ──
            Row(
              children: [
                Icon(safeResult.verdict == 'SAFE' ? Icons.check_circle_outline : Icons.warning_amber_rounded,
                    color: color, size: 20),
                const SizedBox(width: 8),
                Text(
                  safeResult.verdict == 'SAFE' ? 'SYSTEM SECURE' : 'SECURITY ALERT',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // ── Hero Verdict Panel ──
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: color.withValues(alpha: 0.5), width: 2),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(icon, color: color, size: 72),
                  const SizedBox(height: 20),
                  Text(
                    safeResult.verdict == 'SAFE' ? 'NO THREAT DETECTED' : '${safeResult.verdict} DETECTED',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$confidence% ${safeResult.verdict == 'SAFE' ? 'Safety' : 'Critical'} Confidence Score',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: isDark ? Colors.grey[400] : Colors.grey[800],
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Courier',
                    ),
                  ),
                  const SizedBox(height: 24),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: safeResult.confidence,
                      backgroundColor: color.withValues(alpha: 0.1),
                      valueColor: AlwaysStoppedAnimation(color),
                      minHeight: 12,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Tier: ${safeResult.scanTier}',
                        style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey, fontFamily: 'Courier', fontWeight: FontWeight.w700),
                      ),
                      Text(
                        'UUID: ${safeResult.id.split('-').first}',
                        style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey, fontFamily: 'Courier', fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // ── Examined Payload ──
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _dashboardSectionTitle(theme, 'EXAMINED PAYLOAD', color),
                Icon(Icons.copy_rounded, color: theme.colorScheme.onSurfaceVariant, size: 18),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF161618) : Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.colorScheme.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    safeResult.content.isEmpty ? '[No payload content recovered from scan trace]' : safeResult.content,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface,
                      height: 1.5,
                      fontFamily: 'Courier',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (safeResult.verdict != 'SAFE') ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.error.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: theme.colorScheme.error.withValues(alpha: 0.3)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.report_problem_rounded, color: theme.colorScheme.error, size: 18),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Warning: Interacting with this payload may severely compromise your device and personal data.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.error,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ]
                ],
              ),
            ),
            const SizedBox(height: 32),

            // ── Vulnerability Indicators ──
            if (safeResult.indicators.isNotEmpty) ...[
              _dashboardSectionTitle(theme, 'VULNERABILITY INDICATORS (${safeResult.indicators.length} DETECTED)', color),
              const SizedBox(height: 12),
              ...safeResult.indicators.map((indicator) {
                final isCritical = indicator.weight >= 0.8;
                final isMedium = indicator.weight >= 0.4 && indicator.weight < 0.8;
                final indColor = isCritical 
                    ? Colors.redAccent 
                    : (isMedium ? Colors.orangeAccent : Colors.amber);

                // Map raw descriptions to human readable UI strings
                String title = indicator.type.replaceAll('_', ' ');
                String desc = indicator.description;
                if (indicator.type == 'PATTERN_MATCH') {
                  title = 'ALGORITHMIC PATTERN MATCH (SYSTEM)';
                  desc = 'Payload structure closely matches historic data signatures of known phishing infrastructure endpoints.';
                } else if (indicator.type == 'IP_URL') {
                  title = 'OBFUSCATED SERVER ROUTING';
                  desc = 'URL uses an untrusted raw IP address instead of a verified top-level domain. Attackers use this to evade domain-blocklists.';
                } else if (indicator.type == 'NO_SSL') {
                  title = 'UNENCRYPTED TRANSPORT';
                  desc = 'Payload connects over unencrypted HTTP. Data transmitted here can be easily intercepted via Man-in-the-Middle (MitM) attacks.';
                }

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1A1A1C) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: indColor.withValues(alpha: 0.3)),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: indColor.withValues(alpha: 0.1),
                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                          border: Border(bottom: BorderSide(color: indColor.withValues(alpha: 0.2))),
                        ),
                        child: Row(
                          children: [
                            Icon(isCritical ? Icons.cancel_rounded : Icons.info_outline_rounded, color: indColor, size: 20),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                title,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: indColor,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(color: theme.scaffoldBackgroundColor, borderRadius: BorderRadius.circular(6)),
                              child: Text(
                                '${(indicator.weight * 100).toInt()}%',
                                style: TextStyle(color: indColor, fontWeight: FontWeight.w900, fontSize: 13, fontFamily: 'Courier'),
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Risk Level: ${indicator.severity}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: indColor,
                                fontFamily: 'Courier',
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Awareness: $desc',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                                height: 1.4,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 24),
            ],

            // ── Actions ──
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      final content = safeResult.content;
                      final isUrl = content.startsWith('http') || content.startsWith('www.');
                      final category = safeResult.verdict == 'MALICIOUS' ? 'Phishing' : (safeResult.verdict == 'SUSPICIOUS' ? 'Spam' : 'Other');
                      
                      context.go('/community', extra: {
                        'autoTriggerReport': true,
                        'prefilledUrl': isUrl ? content : '',
                        'prefilledDetails': isUrl ? '' : content,
                        'detectedCategory': category,
                        'forensics': safeResult.id,
                      });
                    },
                    icon: Icon(Icons.radar_rounded, size: 20, color: isDark ? Colors.white : Colors.black87),
                    label: Text('Report To Community Radar', style: TextStyle(fontWeight: FontWeight.w700, color: isDark ? Colors.white : Colors.black87)),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      backgroundColor: theme.colorScheme.surfaceContainerHighest,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => context.go('/scanner'),
                    icon: Icon(Icons.hub_rounded, size: 20, color: theme.colorScheme.onSurface),
                    label: Text('Return To Scan Engine', style: TextStyle(fontWeight: FontWeight.w700, color: theme.colorScheme.onSurface)),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      side: BorderSide(color: theme.colorScheme.outlineVariant),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _dashboardSectionTitle(ThemeData theme, String title, Color color) {
    return Text(
      title, 
      style: theme.textTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.w900,
        color: color.withValues(alpha: 0.8),
        letterSpacing: 1.0,
      ),
    );
  }
}
