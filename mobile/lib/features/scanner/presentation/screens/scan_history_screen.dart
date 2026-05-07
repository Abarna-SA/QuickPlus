import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/scan_provider.dart';

class ScanHistoryScreen extends ConsumerStatefulWidget {
  const ScanHistoryScreen({super.key});

  @override
  ConsumerState<ScanHistoryScreen> createState() => _ScanHistoryScreenState();
}

class _ScanHistoryScreenState extends ConsumerState<ScanHistoryScreen> {
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    // Load history on first open
    Future.microtask(() => ref.read(scanProvider.notifier).loadHistory());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final scan = ref.watch(scanProvider);

    // Compute metrics
    final totalScans = scan.history.length;
    final safeCount = scan.history.where((r) => r.verdict == 'SAFE').length;
    final suspiciousCount = scan.history.where((r) => r.verdict == 'SUSPICIOUS').length;
    final maliciousCount = scan.history.where((r) => r.verdict == 'MALICIOUS').length;

    // Filter history
    final filteredHistory = scan.history.where((result) {
      if (_selectedFilter == 'All') return true;
      if (_selectedFilter == 'Safe') return result.verdict == 'SAFE';
      if (_selectedFilter == 'Suspicious') return result.verdict == 'SUSPICIOUS';
      if (_selectedFilter == 'Malicious') return result.verdict == 'MALICIOUS';
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          // ── Advanced App Bar ──
          SliverAppBar(
            floating: true,
            pinned: true,
            elevation: 0,
            toolbarHeight: 64,
            titleSpacing: 24, // Consistent side padding
            backgroundColor: theme.scaffoldBackgroundColor,
            surfaceTintColor: Colors.transparent,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios_new_rounded, color: theme.colorScheme.onSurface, size: 20),
              onPressed: () => context.pop(),
            ),
            title: Text(
              'THREAT ARCHIVE',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w900,
                letterSpacing: 2.0,
                color: theme.colorScheme.onSurface,
                fontFamily: 'Courier',
              ),
            ),
          ),
          
          if (scan.isLoadingHistory && scan.history.isEmpty)
            _buildHistorySkeleton(context, theme, isDark)
          else if (scan.history.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        shape: BoxShape.circle,
                        boxShadow: [
                          if (!isDark)
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.03),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                        ],
                      ),
                      child: Icon(
                        Icons.history_rounded, 
                        size: 64, 
                        color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5)
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'No scans yet', 
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: theme.colorScheme.onSurface,
                      )
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your scan results will appear here securely.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.5,
                      )
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () => context.go('/scanner'),
                        icon: const Icon(Icons.document_scanner_rounded, size: 20),
                        label: const Text('Start Scanning', style: TextStyle(fontWeight: FontWeight.w600)),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else ...[
            // ── Analytics Dashboard ──
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant,
                    ),
                    boxShadow: [
                      if (!isDark)
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.03),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Scans',
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        totalScans.toString(),
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: theme.colorScheme.onSurface,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          _buildStatItem('Safe', safeCount, AppColors.verdictColor('SAFE', isDark: isDark), theme),
                          const SizedBox(width: 12),
                          _buildStatItem('Suspicious', suspiciousCount, AppColors.verdictColor('SUSPICIOUS', isDark: isDark), theme),
                          const SizedBox(width: 12),
                          _buildStatItem('Malicious', maliciousCount, AppColors.verdictColor('MALICIOUS', isDark: isDark), theme),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Filter Chips ──
            SliverToBoxAdapter(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    _buildFilterChip('All', isDark, theme),
                    const SizedBox(width: 8),
                    _buildFilterChip('Safe', isDark, theme),
                    const SizedBox(width: 8),
                    _buildFilterChip('Suspicious', isDark, theme),
                    const SizedBox(width: 8),
                    _buildFilterChip('Malicious', isDark, theme),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),

            // ── History Feed ──
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              sliver: filteredHistory.isEmpty 
              ? SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: Center(
                      child: Text(
                        'No results for $_selectedFilter',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                )
              : SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final result = filteredHistory[index];
                      final color = AppColors.verdictColor(result.verdict, isDark: isDark);
                      final icon = result.verdict == 'SAFE'
                          ? Icons.verified_user_rounded
                          : result.verdict == 'SUSPICIOUS'
                              ? Icons.warning_rounded
                              : Icons.gpp_bad_rounded;

                      final dateFormat = DateFormat('MMM dd, yyyy • hh:mm a');
                      final formattedDate = dateFormat.format(result.scannedAt.toLocal());

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant,
                          ),
                          boxShadow: [
                            if (!isDark)
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.02),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              )
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () => context.push('/scan/${result.id}'),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: color.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(icon, color: color, size: 20),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          result.content.replaceAll('\n', ' '),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: theme.textTheme.bodySmall?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            color: theme.colorScheme.onSurface,
                                            height: 1.4,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: color.withValues(alpha: 0.1),
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              child: Text(
                                                result.verdict,
                                                style: TextStyle(
                                                  color: color, 
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 9,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              '${(result.confidence * 100).toInt()}% conf',
                                              style: TextStyle(
                                                color: theme.colorScheme.onSurfaceVariant, 
                                                fontWeight: FontWeight.w600,
                                                fontSize: 10,
                                              ),
                                            ),
                                            const Spacer(),
                                            Icon(
                                              Icons.access_time_rounded,
                                              size: 10,
                                              color: isDark ? Colors.grey[600] : Colors.grey[500],
                                            ),
                                            const SizedBox(width: 3),
                                            Text(
                                              formattedDate,
                                              style: TextStyle(
                                                color: isDark ? Colors.grey[600] : Colors.grey[500],
                                                fontSize: 10,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    childCount: filteredHistory.length,
                  ),
                ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 40)), // Bottom padding
          ],
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, int count, Color color, ThemeData theme) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withValues(alpha: 0.2),
          ),
        ),
        child: Column(
          children: [
            Text(
              count.toString(),
              style: TextStyle(
                color: color,
                fontSize: 20,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: theme.colorScheme.onSurfaceVariant,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isDark, ThemeData theme) {
    final isSelected = _selectedFilter == label;
    final primaryColor = theme.colorScheme.primary;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          setState(() {
            _selectedFilter = label;
          });
        }
      },
      showCheckmark: false,
      backgroundColor: theme.colorScheme.surface,
      selectedColor: isDark ? primaryColor.withValues(alpha: 0.2) : primaryColor.withValues(alpha: 0.1),
      labelStyle: TextStyle(
        color: isSelected ? primaryColor : (theme.colorScheme.onSurfaceVariant),
        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
      ),
      side: BorderSide(
        color: isSelected 
            ? primaryColor.withValues(alpha: 0.5) 
            : (theme.colorScheme.outline),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  Widget _buildHistorySkeleton(BuildContext context, ThemeData theme, bool isDark) {
    final baseColor = isDark ? Colors.grey[800]! : Colors.grey[300]!;
    final highlightColor = isDark ? Colors.grey[700]! : Colors.grey[100]!;
    final surfaceColor = isDark ? Colors.black : Colors.white;

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (index == 0) {
            // Stats Dashboard Skeleton
            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: Shimmer.fromColors(
                baseColor: baseColor,
                highlightColor: highlightColor,
                child: Container(
                  height: 160,
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
              ),
            );
          } else if (index == 1) {
            // Filter Chips Skeleton
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: List.generate(4, (i) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Shimmer.fromColors(
                    baseColor: baseColor,
                    highlightColor: highlightColor,
                    child: Container(
                      width: 80,
                      height: 40,
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                )),
              ),
            );
          } else if (index == 2) {
            return const SizedBox(height: 16);
          } else {
            // Feed Detail Item Skeleton
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
              child: Shimmer.fromColors(
                baseColor: baseColor,
                highlightColor: highlightColor,
                child: Container(
                  height: 80,
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            );
          }
        },
        childCount: 8, // 1 stats + 1 filter row + 1 spacer + 5 items
      ),
    );
  }
}
