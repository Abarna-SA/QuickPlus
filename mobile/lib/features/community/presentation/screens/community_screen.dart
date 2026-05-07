import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import '../providers/community_providers.dart';

import 'dart:ui' as ui;

class CommunityScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData;
  const CommunityScreen({super.key, this.initialData});

  @override
  ConsumerState<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends ConsumerState<CommunityScreen> {
  // Filter states
  String _selectedSort = 'Recent';
  String _selectedTime = 'All Time';
  final List<String> _selectedCategories = [];

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null && widget.initialData!['autoTriggerReport'] == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showReportScamSheet(
          context,
          Theme.of(context).brightness == Brightness.dark,
          Theme.of(context),
          prefilledUrl: widget.initialData!['prefilledUrl'],
          prefilledDetails: widget.initialData!['prefilledDetails'],
          prefilledCategory: widget.initialData!['detectedCategory'],
          forensics: widget.initialData!['forensics'],
        );
      });
    }
  }

  String _timeAgo(DateTime d) {
    final diff = DateTime.now().difference(d);
    if (diff.inDays > 365) return '${(diff.inDays / 365).floor()}y ago';
    if (diff.inDays > 30) return '${(diff.inDays / 30).floor()}mo ago';
    if (diff.inDays > 0) return '${diff.inDays}d ago';
    if (diff.inHours > 0) return '${diff.inHours}h ago';
    if (diff.inMinutes > 0) return '${diff.inMinutes}m ago';
    return 'Just now';
  }

  void _showFilterSheet(BuildContext context, bool isDark, ThemeData theme) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 16.0, sigmaY: 16.0),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.65,
                decoration: BoxDecoration(
                  color: isDark 
                      ? theme.colorScheme.surface.withValues(alpha: 0.85)
                      : theme.colorScheme.surfaceContainerHigh.withValues(alpha: 0.90),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                  border: Border(
                    top: BorderSide(
                      color: isDark 
                          ? Colors.white.withValues(alpha: 0.15) 
                          : Colors.black.withValues(alpha: 0.05), 
                      width: 1.5
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    // Handle bar
                    Center(
                      child: Container(
                        margin: const EdgeInsets.only(top: 12, bottom: 16),
                        width: 48,
                        height: 5,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.outline.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Filters',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              iconSize: 20,
                              icon: const Icon(Icons.close_rounded),
                              onPressed: () => Navigator.pop(context),
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Divider(height: 1, color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),

                  // ── Filter Options ──
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        // Sort By
                        Text(
                          'Sort By',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: ['Recent', 'Most Verified', 'High Risk'].map((sort) {
                            final isSelected = _selectedSort == sort;
                            return _buildFilterOptionChip(
                              theme: theme,
                              isDark: isDark,
                              label: sort,
                              isSelected: isSelected,
                              onTap: () => setSheetState(() => _selectedSort = sort),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),

                        // Time Range
                        Text(
                          'Time Range',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: ['All Time', 'Last 24 Hours', 'Past Week', 'Past Month'].map((time) {
                            final isSelected = _selectedTime == time;
                            return _buildFilterOptionChip(
                              theme: theme,
                              isDark: isDark,
                              label: time,
                              isSelected: isSelected,
                              onTap: () => setSheetState(() => _selectedTime = time),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),

                        // Categories
                        Text(
                          'Categories',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            'KYC Scam', 'UPI Fraud', 'TRAI Threat', 
                            'OTP Theft', 'Lottery', 'Job Scam', 
                            'Delivery', 'Banking'
                          ].map((cat) {
                            final isSelected = _selectedCategories.contains(cat);
                            return _buildFilterOptionChip(
                              theme: theme,
                              isDark: isDark,
                              label: cat,
                              isSelected: isSelected,
                              isCategory: true,
                              onTap: () {
                                setSheetState(() {
                                  if (isSelected) {
                                    _selectedCategories.remove(cat);
                                  } else {
                                    _selectedCategories.add(cat);
                                  }
                                });
                              },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),

                  // ── Action Buttons ──
                  Container(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      border: Border(
                        top: BorderSide(
                          color: theme.colorScheme.outlineVariant,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              setSheetState(() {
                                _selectedSort = 'Recent';
                                _selectedTime = 'All Time';
                                _selectedCategories.clear();
                              });
                            },
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              side: BorderSide(color: theme.colorScheme.outline),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: Text(
                              'Reset',
                              style: TextStyle(
                                color: theme.colorScheme.onSurface,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: FilledButton(
                            onPressed: () {
                              setState(() {}); // Update main screen if needed
                              Navigator.pop(context);
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text(
                              'Apply Filters',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            );
          },
        );
      },
    );
  }

  Widget _buildFilterOptionChip({
    required ThemeData theme,
    required bool isDark,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    bool isCategory = false,
  }) {
    const activeColor = AppColors.primary;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected 
                ? activeColor.withValues(alpha: 0.1)
                : (theme.colorScheme.surfaceContainer),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected 
                  ? activeColor.withValues(alpha: 0.5)
                  : Colors.transparent,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isSelected && isCategory) ...[
                const Icon(Icons.check_rounded, size: 14, color: activeColor),
                const SizedBox(width: 4),
              ],
              Text(
                label,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected 
                      ? activeColor
                      : (theme.colorScheme.onSurfaceVariant),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showReportScamSheet(
    BuildContext context, 
    bool isDark, 
    ThemeData theme, {
    String? prefilledUrl,
    String? prefilledDetails,
    String? prefilledCategory,
    String? forensics,
  }) {
    String? selectedCategory = prefilledCategory;
    final titleCtrl = TextEditingController();
    final detailsCtrl = TextEditingController(text: prefilledDetails);
    final sourceCtrl = TextEditingController(text: prefilledUrl);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 16.0, sigmaY: 16.0),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.85,
                decoration: BoxDecoration(
                  color: isDark 
                      ? theme.colorScheme.surface.withValues(alpha: 0.85)
                      : theme.colorScheme.surfaceContainerHigh.withValues(alpha: 0.90),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                  border: Border(
                    top: BorderSide(
                      color: isDark 
                          ? Colors.white.withValues(alpha: 0.15) 
                          : Colors.black.withValues(alpha: 0.05), 
                      width: 1.5
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    // Handle bar
                    Center(
                      child: Container(
                        margin: const EdgeInsets.only(top: 12, bottom: 16),
                        width: 48,
                        height: 5,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.outline.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  
                  // Header area
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (forensics != null) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.auto_awesome_rounded, size: 14, color: AppColors.primary),
                                const SizedBox(width: 6),
                                Text(
                                  '✦ Auto-Linked from Scan',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Report a Scam',
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -0.5,
                                    color: theme.colorScheme.onSurface,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Help the community stay safe.',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.security_rounded, color: AppColors.primary, size: 28),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                  
                  // Content Scroll View
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildReportTextField(
                            theme: theme,
                            isDark: isDark,
                            label: 'Title',
                            hint: 'E.g., Fake KYC Update SMS from SBI',
                            icon: Icons.title_rounded,
                            controller: titleCtrl,
                          ),
                          const SizedBox(height: 16),
                          
                          _buildReportDropdown(
                            theme: theme,
                            isDark: isDark,
                            label: 'Category',
                            hint: 'Select scam category',
                            icon: Icons.category_rounded,
                            items: const ['KYC Scam', 'UPI Fraud', 'Job Scam', 'Lottery Scam', 'Phishing', 'Malware', 'Spam', 'URL Fraud', 'Other'],
                            value: selectedCategory,
                            onChanged: (value) {
                              setSheetState(() {
                                selectedCategory = value;
                              });
                            },
                          ),
                          const SizedBox(height: 16),
                          
                          _buildReportTextField(
                            theme: theme,
                            isDark: isDark,
                            label: 'Message / Details',
                            hint: 'Describe the scam in detail. What did they say?',
                            icon: Icons.description_rounded,
                            maxLines: 4,
                            controller: detailsCtrl,
                          ),
                          const SizedBox(height: 16),
                          
                          _buildReportTextField(
                            theme: theme,
                            isDark: isDark,
                            label: 'Reported Source (Sender ID / Number)',
                            hint: 'E.g., +91 9876543210 or VM-SBIKCJ',
                            icon: Icons.contact_phone_rounded,
                            controller: sourceCtrl,
                          ),
                          const SizedBox(height: 20),
                          
                          // Add Proof Section
                          Text(
                            'Add Proof (Optional)',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 8),
                          InkWell(
                            onTap: () {},
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.surfaceContainerHigh,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: theme.colorScheme.outline,
                                  style: BorderStyle.solid,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Icon(Icons.add_photo_alternate_rounded, size: 32, color: theme.colorScheme.onSurfaceVariant),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Upload Screenshot or Image',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ),

                  // Compact Floating Submit Button
                  Container(
                    padding: EdgeInsets.fromLTRB(24, 16, 24, MediaQuery.of(context).viewInsets.bottom + 32),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () async {
                          if (selectedCategory == null || detailsCtrl.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Please select category and provide details.')),
                            );
                            return;
                          }
                          
                          // Smart title auto-generation
                          String finalTitle = titleCtrl.text;
                          if (finalTitle.isEmpty && sourceCtrl.text.isNotEmpty) {
                            finalTitle = "Suspicious Link Report: ${sourceCtrl.text}";
                          }
                          
                          try {
                            await ref.read(communityReportsNotifierProvider.notifier).submitReport(
                              category: selectedCategory!.replaceAll(' ', '_').toUpperCase(),
                              content: '${finalTitle}\n\n${detailsCtrl.text}',
                              description: sourceCtrl.text,
                            );
                            
                            if (!context.mounted) return;
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text('Scam report submitted & scanned successfully.'),
                                backgroundColor: AppColors.safe,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                            );
                          } catch (e) {
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(e.toString().replaceAll('Exception: ', ''))),
                            );
                          }
                        },
                        icon: const Icon(Icons.send_rounded, size: 20),
                        label: const Text(
                          'Submit Report',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                            letterSpacing: 0.5,
                          ),
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 8,
                          shadowColor: AppColors.primary.withValues(alpha: 0.4),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

  Widget _buildReportTextField({
    required ThemeData theme,
    required bool isDark,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextEditingController? controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          style: TextStyle(
            color: theme.colorScheme.onSurface,
            fontSize: 14,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: theme.colorScheme.onSurfaceVariant,
              fontSize: 13,
            ),
            prefixIcon: maxLines == 1 ? Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant) : null,
            filled: true,
            fillColor: theme.colorScheme.surfaceContainer,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildReportDropdown({
    required ThemeData theme,
    required bool isDark,
    required String label,
    required String hint,
    required IconData icon,
    required List<String> items,
    String? value,
    ValueChanged<String?>? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: theme.colorScheme.outlineVariant),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: value,
              hint: Row(
                children: [
                  Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Text(
                    hint,
                    style: TextStyle(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              items: items.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(
                    value,
                    style: TextStyle(
                      color: theme.colorScheme.onSurface,
                      fontSize: 14,
                    ),
                  ),
                );
              }).toList(),
              onChanged: onChanged ?? (_) {},
              icon: Icon(Icons.keyboard_arrow_down_rounded, color: theme.colorScheme.onSurfaceVariant),
              dropdownColor: theme.colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }

  @override

  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    final statsAsync = ref.watch(communityStatsProvider);
    final reportsAsync = ref.watch(communityReportsNotifierProvider);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showReportScamSheet(context, isDark, theme),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        icon: const Icon(Icons.add_moderator_rounded, size: 20),
        label: const Text('Report Scam', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(communityStatsProvider);
          await ref.read(communityReportsNotifierProvider.notifier).refresh();
        },
        color: AppColors.primary,
        backgroundColor: theme.colorScheme.surface,
        displacement: 60,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
          // ── Advanced App Bar ──
          SliverAppBar(
            floating: true,
            pinned: true,
            elevation: 0,
            toolbarHeight: 64,
            titleSpacing: 20,
            backgroundColor: theme.scaffoldBackgroundColor,
            surfaceTintColor: Colors.transparent,
            title: Text(
              'Community',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
                color: theme.colorScheme.onSurface,
              ),
            ),
            centerTitle: false,
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 20.0),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: theme.colorScheme.surface,
                    border: Border.all(color: theme.colorScheme.outlineVariant),
                    boxShadow: [
                      if (!isDark)
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        )
                    ],
                  ),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    iconSize: 18,
                    icon: const Icon(Icons.leaderboard_rounded),
                    color: theme.colorScheme.onSurface,
                    onPressed: () {},
                  ),
                ),
              ),
            ],
          ),

          // ── Body Content ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),

                  // ── Stats Row (Ultra Compact) ──
                  statsAsync.when(
                    data: (stats) => Row(
                      children: [
                        Expanded(child: _statCard(theme, isDark, '${stats.totalReports}', 'Reports', Icons.flag_rounded, AppColors.primary)),
                        const SizedBox(width: 10),
                        Expanded(child: _statCard(theme, isDark, '${stats.activePatterns}', 'Patterns', Icons.pattern_rounded, AppColors.secondary)),
                        const SizedBox(width: 10),
                        Expanded(child: _statCard(theme, isDark, '${stats.verifiedReports}', 'Verified', Icons.shield_rounded, AppColors.safe)),
                      ],
                    ),
                    loading: () => _buildStatsSkeleton(theme, isDark),
                    error: (e, _) => const Center(child: Text('Failed to load stats')),
                  ),
                  const SizedBox(height: 24),

                  // ── Community Feed Header ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Live Feed',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: theme.colorScheme.onSurface,
                          letterSpacing: 0.5,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(10),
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
                            borderRadius: BorderRadius.circular(10),
                            onTap: () => _showFilterSheet(context, isDark, theme),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              child: Row(
                                children: [
                                  Icon(Icons.tune_rounded, size: 14, color: theme.colorScheme.onSurface),
                                  const SizedBox(width: 6),
                                  Text(
                                    'Filter',
                                    style: TextStyle(
                                      color: theme.colorScheme.onSurface,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                  if (_selectedCategories.isNotEmpty || _selectedSort != 'Recent' || _selectedTime != 'All Time') ...[
                                    const SizedBox(width: 6),
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const BoxDecoration(
                                        color: AppColors.primary,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ]
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  
                  // Active Filter Pills
                  if (_selectedSort != 'Recent' || _selectedTime != 'All Time' || _selectedCategories.isNotEmpty) ...[
                    SizedBox(
                      height: 26,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          if (_selectedSort != 'Recent') _activeFilterPill('Sort: $_selectedSort', isDark),
                          if (_selectedSort != 'Recent') const SizedBox(width: 6),
                          if (_selectedTime != 'All Time') _activeFilterPill('Time: $_selectedTime', isDark),
                          if (_selectedTime != 'All Time') const SizedBox(width: 6),
                          ..._selectedCategories.map((c) => Padding(
                            padding: const EdgeInsets.only(right: 6.0),
                            child: _activeFilterPill(c, isDark),
                          )),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],

                  // Feed List
                  reportsAsync.when(
                    data: (reports) {
                      if (reports.isEmpty) {
                        return const Center(child: Padding(
                          padding: EdgeInsets.all(32.0),
                          child: Text('No reports found.'),
                        ));
                      }
                      return Column(
                        children: reports.map((report) {
                          final riskLvl = report.isVerified ? 'High' : (report.confirmationCount > 10 ? 'Medium' : 'Low');
                          final rScore = report.isVerified 
                                ? (90 + (report.confirmationCount % 10)) 
                                : (50 + (report.confirmationCount * 2 > 39 ? 39 : report.confirmationCount * 2));
                          final titleStr = '${report.category.replaceAll('_', ' ')} Alert';

                          final parts = report.content.split('\n\n');
                          final displayTitle = parts.length > 1 ? parts.first : titleStr;
                          final displayContent = parts.length > 1 ? parts.sublist(1).join('\n\n') : report.content;

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: _reportCard(
                              theme: theme,
                              isDark: isDark,
                              category: report.category.replaceAll('_', ' '),
                              title: displayTitle,
                              content: displayContent,
                              reportedSource: report.url,
                              confirms: report.confirmationCount,
                              rejects: report.rejectionCount,
                              time: _timeAgo(report.createdAt),
                              riskLevel: riskLvl,
                              riskScore: rScore,
                              senderName: report.reporterName ?? 'Community Member',
                              senderUuid: report.reporterMaskedUuid,
                              userVoted: report.userVoted,
                              onVote: (isUp) async {
                                if (report.userVoted != null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('You have already casted your vote for this report!'),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                  return;
                                }
                                try {
                                  await ref.read(communityReportsNotifierProvider.notifier).voteOnReport(report.id, isUp);
                                } catch (e) {
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(e.toString().replaceAll('Exception: ', ''))),
                                  );
                                }
                              },
                            ),
                          );
                        }).toList(),
                      );
                    },
                    loading: () => Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: _buildFeedSkeleton(theme, isDark),
                    ),
                    error: (e, _) => Center(child: Padding(
                       padding: const EdgeInsets.all(32.0),
                       child: Text('Error loading reports: $e'),
                    )),
                  ),
                  
                  const SizedBox(height: 100), // Padding for FAB
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _activeFilterPill(String label, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _statCard(ThemeData theme, bool isDark, String value, String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
            ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: theme.colorScheme.onSurface,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _reportCard({
    required ThemeData theme,
    required bool isDark,
    required String category,
    required String title,
    required String content,
    required String? reportedSource,
    required int confirms,
    required int rejects,
    required String time,
    required String riskLevel,
    required int riskScore,
    required String senderName,
    required String? senderUuid,
    required String? userVoted,
    required Function(bool) onVote,
  }) {
    final riskColor = riskScore >= 90 
        ? AppColors.phishing 
        : (riskScore >= 70 ? Colors.orange : Colors.yellow[700]!);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.outlineVariant,
        ),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Category, Time, Menu
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 12, 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.phishing.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.phishing.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.warning_rounded, size: 10, color: AppColors.phishing),
                      const SizedBox(width: 4),
                      Text(
                        category,
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: AppColors.phishing,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.access_time_rounded,
                  size: 12,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Text(
                  time,
                  style: TextStyle(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.more_horiz_rounded,
                  size: 16,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
          
          // Body: Title and content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: theme.colorScheme.onSurface,
                    fontSize: 14,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  content,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
                if (reportedSource != null && reportedSource.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF1E1E1E) : Colors.grey[50],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: theme.colorScheme.outlineVariant),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.link_rounded, size: 14, color: theme.colorScheme.onSurfaceVariant),
                            const SizedBox(width: 6),
                            Text(
                              'Reported Source',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          reportedSource,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                            decoration: TextDecoration.underline,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          const SizedBox(height: 16),

          // Info Section
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainer,
              border: Border.symmetric(
                horizontal: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
            ),
            child: Row(
              children: [
                // Sender Info
                Expanded(
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.grey[800] : Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: theme.colorScheme.outlineVariant),
                        ),
                        child: Icon(Icons.person_search_rounded, size: 12, color: theme.colorScheme.onSurfaceVariant),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Reported By',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                                color: theme.colorScheme.onSurfaceVariant,
                                letterSpacing: 0.5,
                              ),
                            ),
                            Text(
                              senderName,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: theme.colorScheme.onSurface,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (senderUuid != null)
                              Text(
                                senderUuid,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: theme.colorScheme.onSurfaceVariant,
                                  fontFamily: 'monospace',
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Risk Score
                Container(
                  width: 1,
                  height: 24,
                  color: theme.colorScheme.outline,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Original Scan Score',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurfaceVariant,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          riskScore.toString(),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: riskColor,
                          ),
                        ),
                        Text(
                          '/100',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Footer
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                _voteButton(
                  theme, isDark, Icons.arrow_upward_rounded, confirms.toString(), AppColors.safe,
                  userVoted == 'UP',
                  () => onVote(true),
                ),
                const SizedBox(width: 8),
                _voteButton(
                  theme, isDark, Icons.arrow_downward_rounded, rejects.toString(), AppColors.phishing,
                  userVoted == 'DOWN',
                  () => onVote(false),
                ),
                const Spacer(),
                if (confirms >= 50)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.safe.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.verified_user_rounded, size: 12, color: AppColors.safe),
                        SizedBox(width: 4),
                        Text(
                          'Community Verified',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppColors.safe,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _voteButton(ThemeData theme, bool isDark, IconData icon, String count, Color activeColor, bool isActive, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: isActive ? activeColor.withValues(alpha: 0.15) : (isDark ? Colors.grey[900] : Colors.grey[100]),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isActive ? activeColor.withValues(alpha: 0.3) : theme.colorScheme.outlineVariant
            ),
          ),
          child: Row(
            children: [
              Icon(icon, size: 14, color: isActive ? activeColor : theme.colorScheme.onSurfaceVariant),
              const SizedBox(width: 4),
              Text(
                count,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: isActive ? activeColor : theme.colorScheme.onSurfaceVariant,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsSkeleton(ThemeData theme, bool isDark) {
    return Shimmer.fromColors(
      baseColor: isDark ? Colors.grey[850]! : Colors.grey[300]!,
      highlightColor: isDark ? Colors.grey[800]! : Colors.grey[100]!,
      child: Row(
        children: List.generate(3, (index) => Expanded(
          child: Container(
            margin: EdgeInsets.only(right: index < 2 ? 10 : 0),
            height: 90,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        )),
      ),
    );
  }

  Widget _buildFeedSkeleton(ThemeData theme, bool isDark) {
    return Shimmer.fromColors(
      baseColor: isDark ? Colors.grey[850]! : Colors.grey[300]!,
      highlightColor: isDark ? Colors.grey[800]! : Colors.grey[100]!,
      child: Column(
        children: List.generate(4, (index) => Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Container(
            height: 180,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        )),
      ),
    );
  }
}
