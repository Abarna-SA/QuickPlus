import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../auth/data/models/auth_response.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../core/services/notification_scanner.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> with WidgetsBindingObserver {
  bool _notifPermission = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkPermission();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _checkPermission();
  }

  Future<void> _checkPermission() async {
    final granted = await notificationScanner.isPermissionGranted();
    if (mounted) setState(() => _notifPermission = granted);
  }

  String _themeModeLabel(ThemeMode mode) {
    if (mode == ThemeMode.light) return 'Light';
    if (mode == ThemeMode.dark) return 'Dark';
    return 'System Default';
  }

  void _showThemeDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Appearance', style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<ThemeMode>(
              title: Text('System Default', style: TextStyle(color: Theme.of(context).colorScheme.onSurface)),
              value: ThemeMode.system,
              groupValue: ref.watch(themeProvider),
              activeColor: Theme.of(context).colorScheme.primary,
              onChanged: (val) {
                ref.read(themeProvider.notifier).setThemeMode(val!);
                Navigator.pop(ctx);
              },
            ),
            RadioListTile<ThemeMode>(
              title: Text('Light', style: TextStyle(color: Theme.of(context).colorScheme.onSurface)),
              value: ThemeMode.light,
              groupValue: ref.watch(themeProvider),
              activeColor: Theme.of(context).colorScheme.primary,
              onChanged: (val) {
                ref.read(themeProvider.notifier).setThemeMode(val!);
                Navigator.pop(ctx);
              },
            ),
            RadioListTile<ThemeMode>(
              title: Text('Dark', style: TextStyle(color: Theme.of(context).colorScheme.onSurface)),
              value: ThemeMode.dark,
              groupValue: ref.watch(themeProvider),
              activeColor: Theme.of(context).colorScheme.primary,
              onChanged: (val) {
                ref.read(themeProvider.notifier).setThemeMode(val!);
                Navigator.pop(ctx);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final auth = ref.watch(authProvider);
    final user = auth.user;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          // ── Advanced App Bar ──
          SliverAppBar(
            floating: true,
            pinned: true,
            elevation: 0,
            toolbarHeight: 60,
            titleSpacing: 16,
            backgroundColor: theme.scaffoldBackgroundColor,
            surfaceTintColor: Colors.transparent,
            title: Text(
              'Profile & Settings',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
                color: theme.colorScheme.onSurface,
              ),
            ),
            centerTitle: false,
            actions: const [],
          ),

          // ── Body Content ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),

                  // ── Profile Head Card ──
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: theme.colorScheme.outlineVariant),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [AppColors.primary, AppColors.secondary],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: user?.avatarPath != null
                              ? ClipOval(
                                  child: Image.file(
                                    File(user!.avatarPath!),
                                    width: 56,
                                    height: 56,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : Center(
                                  child: Text(
                                    (user != null && user.username.isNotEmpty) ? user.username[0].toUpperCase() : 'U',
                                    style: const TextStyle(
                                      color: Colors.white, 
                                      fontSize: 24, 
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user != null && user.firstName != null 
                                    ? '${user.firstName} ${user.lastName ?? ""}'.trim() 
                                    : user?.username ?? 'User',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: theme.colorScheme.onSurface,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                user?.email ?? 'user@example.com',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              if (user != null && !user.isEmailVerified) ...[
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.warning_amber_rounded, size: 14, color: isDark ? Colors.orange[300] : Colors.orange[700]),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Email unverified',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: isDark ? Colors.orange[300] : Colors.orange[700],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isDark ? const Color(0xFF2A2A3A) : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                          ),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            iconSize: 18,
                            icon: const Icon(Icons.edit_rounded),
                            color: theme.colorScheme.onSurface,
                            onPressed: () {
                              if (user != null) {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  builder: (ctx) => _EditProfileSheet(user: user),
                                );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ── PhishGuard Protection ──
                  _sectionTitle(theme, isDark, 'Protection Status'),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _notifPermission
                          ? (isDark ? AppColors.safe.withValues(alpha: 0.05) : AppColors.safe.withValues(alpha: 0.08))
                          : (isDark ? AppColors.suspicious.withValues(alpha: 0.05) : AppColors.suspicious.withValues(alpha: 0.08)),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _notifPermission
                            ? AppColors.safe.withValues(alpha: 0.3)
                            : AppColors.suspicious.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: _notifPermission
                                ? AppColors.safe.withValues(alpha: 0.1)
                                : AppColors.suspicious.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _notifPermission ? Icons.shield_rounded : Icons.shield_outlined,
                            color: _notifPermission ? AppColors.safe : AppColors.suspicious,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _notifPermission ? 'PhishGuard Active' : 'Protection Disabled',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: theme.colorScheme.onSurface,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _notifPermission
                                    ? 'Scanning WhatsApp & SMS'
                                    : 'Enable for auto-scanning',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch.adaptive(
                          value: _notifPermission,
                          activeTrackColor: AppColors.safe,
                          onChanged: (v) {
                            if (!_notifPermission) notificationScanner.requestPermission();
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ── Security ──
                  _sectionTitle(theme, isDark, 'Security'),
                  const SizedBox(height: 8),
                  _buildSettingsGroup(
                    theme,
                    [
                      _settingsTile(context, theme, Icons.lock_outline_rounded, 'Change Password', () {}),
                      _settingsTileDivider(theme),
                      _settingsTile(context, theme, Icons.devices_rounded, 'Active Sessions', () {}),
                      _settingsTileDivider(theme),
                      _settingsTile(context, theme, Icons.security_rounded, 'Two-Factor Auth', () {}, trailing: 'Coming Soon'),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // ── Preferences ──
                  _sectionTitle(theme, isDark, 'Preferences'),
                  const SizedBox(height: 8),
                  _buildSettingsGroup(
                    theme,
                    [
                      _settingsTile(context, theme, Icons.notifications_none_rounded, 'Notifications', () {}),
                      _settingsTileDivider(theme),
                      _settingsTile(context, theme, Icons.dark_mode_rounded, 'Appearance', () {
                        _showThemeDialog(context, ref);
                      }, trailing: _themeModeLabel(ref.watch(themeProvider))),
                      _settingsTileDivider(theme),
                      _settingsTile(context, theme, Icons.language_rounded, 'Language', () {}, trailing: 'English'),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // ── About ──
                  _sectionTitle(theme, isDark, 'About'),
                  const SizedBox(height: 8),
                  _buildSettingsGroup(
                    theme,
                    [
                      _settingsTile(context, theme, Icons.info_outline_rounded, 'About Quick+', () {
                        context.push('/about');
                      }),
                      _settingsTileDivider(theme),
                      _settingsTile(context, theme, Icons.policy_outlined, 'Privacy Policy', () {
                        context.push('/policy?type=privacy');
                      }),
                      _settingsTileDivider(theme),
                      _settingsTile(context, theme, Icons.description_outlined, 'Terms of Service', () {
                        context.push('/policy?type=terms');
                      }),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // ── Logout ──
                  FilledButton.icon(
                    onPressed: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          backgroundColor: theme.colorScheme.surface,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          title: Text('Sign Out', style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold)),
                          content: Text('Are you sure you want to sign out?', style: TextStyle(color: theme.colorScheme.onSurfaceVariant)),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx, false), 
                              child: Text('Cancel', style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w600)),
                            ),
                            FilledButton(
                              onPressed: () => Navigator.pop(ctx, true), 
                              style: FilledButton.styleFrom(
                                backgroundColor: theme.colorScheme.error,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: const Text('Sign Out', style: TextStyle(fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                      );
                      if (confirmed == true) {
                        await ref.read(authProvider.notifier).logout();
                        if (context.mounted) context.go('/login');
                      }
                    },
                    icon: const Icon(Icons.logout_rounded, size: 20),
                    label: const Text('Sign Out', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                    style: FilledButton.styleFrom(
                      backgroundColor: theme.colorScheme.error.withValues(alpha: 0.1),
                      foregroundColor: theme.colorScheme.error,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // ── Delete Account ──
                  TextButton.icon(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          backgroundColor: theme.colorScheme.surface,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          title: Text('Delete Account', style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold)),
                          content: Text(
                              'This will permanently delete your account and all data. This action cannot be undone.', 
                              style: TextStyle(color: theme.colorScheme.onSurfaceVariant)),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx), 
                              child: Text('Cancel', style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w600)),
                            ),
                            FilledButton(
                              onPressed: () => Navigator.pop(ctx),
                              style: FilledButton.styleFrom(
                                backgroundColor: theme.colorScheme.error,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: const Text('Delete Permanently', style: TextStyle(fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                      );
                    },
                    icon: const Icon(Icons.delete_outline_rounded, size: 20),
                    label: const Text('Delete Account', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                    style: TextButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // ── Version ──
                  Center(
                    child: Text(
                      'Quick+ v0.1.0',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(ThemeData theme, bool isDark, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 4),
      child: Text(
        title, 
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: theme.colorScheme.onSurface,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(ThemeData theme, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _settingsTileDivider(ThemeData theme) {
    return Divider(
      height: 1,
      color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
      indent: 56, // Align with text
    );
  }

  Widget _settingsTile(
    BuildContext context, 
    ThemeData theme, 
    IconData icon, 
    String title, 
    VoidCallback onTap,
    {String? trailing}
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
                ),
                child: Icon(
                  icon,
                  size: 18,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
              if (trailing != null) ...[
                Text(
                  trailing,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditProfileSheet extends ConsumerStatefulWidget {
  final AuthUser user;

  const _EditProfileSheet({required this.user});

  @override
  ConsumerState<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends ConsumerState<_EditProfileSheet> {
  late final TextEditingController _firstController;
  late final TextEditingController _lastController;
  String? _localAvatarPath;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _firstController = TextEditingController(text: widget.user.firstName ?? "");
    _lastController = TextEditingController(text: widget.user.lastName ?? "");
    _localAvatarPath = widget.user.avatarPath;
  }

  @override
  void dispose() {
    _firstController.dispose();
    _lastController.dispose();
    super.dispose();
  }

  Future<void> _pickAvatar() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
      if (picked != null) {
        setState(() => _localAvatarPath = picked.path);
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('${widget.user.id}_avatar', picked.path);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to pick image: $e')));
      }
    }
  }

  Future<void> _saveChanges() async {
    setState(() => _isLoading = true);
    
    // Simulate slight save latency for premium feel
    await Future.delayed(const Duration(milliseconds: 600));

    if (mounted) {
      ref.read(authProvider.notifier).updateLocalProfile(
            firstName: _firstController.text.trim(),
            lastName: _lastController.text.trim(),
            avatarPath: _localAvatarPath,
          );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    
    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset, left: 16, right: 16, top: 16),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 20,
              spreadRadius: 5,
            )
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Edit Profile',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: GestureDetector(
                onTap: _pickAvatar,
                child: Stack(
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.secondary],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        border: Border.all(color: theme.colorScheme.outlineVariant, width: 2),
                      ),
                      child: _localAvatarPath != null
                          ? ClipOval(
                              child: Image.file(
                                File(_localAvatarPath!),
                                width: 96,
                                height: 96,
                                fit: BoxFit.cover,
                              ),
                            )
                          : Center(
                              child: Text(
                                widget.user.username.isNotEmpty ? widget.user.username[0].toUpperCase() : 'U',
                                style: const TextStyle(
                                  color: Colors.white, 
                                  fontSize: 40, 
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: theme.colorScheme.surface, width: 2),
                        ),
                        child: const Icon(Icons.camera_alt_rounded, size: 16, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _firstController,
              decoration: InputDecoration(
                labelText: 'First Name',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: const Icon(Icons.person_outline_rounded),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _lastController,
              decoration: InputDecoration(
                labelText: 'Last Name',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: const Icon(Icons.badge_outlined),
              ),
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _isLoading ? null : _saveChanges,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: _isLoading 
                  ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Text('Save Changes', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
