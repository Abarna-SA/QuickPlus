import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/auth_provider.dart';
import '../widgets/auth_gradient_background.dart';
import '../widgets/password_strength_indicator.dart';

/// 3-step forgot password flow:
/// Step 1: Enter email → sends OTP
/// Step 2: Enter 6-digit OTP code
/// Step 3: Set new password

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen>
    with TickerProviderStateMixin {
  int _step = 0; // 0=email, 1=OTP, 2=new password
  bool _isLoading = false;
  String? _errorMessage;

  // Controllers
  final _emailCtrl = TextEditingController();
  final _otpControllers = List.generate(6, (_) => TextEditingController());
  final _otpFocusNodes = List.generate(6, (_) => FocusNode());
  final _newPasswordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  // Countdown timer for resend
  Timer? _resendTimer;
  int _resendCountdown = 0;

  // Animation
  late AnimationController _stepAnimController;
  late Animation<Offset> _slideIn;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _stepAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _slideIn = Tween<Offset>(
      begin: const Offset(0.3, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _stepAnimController,
      curve: Curves.easeOutCubic,
    ));
    _fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
      parent: _stepAnimController,
      curve: Curves.easeOut,
    ));
    _stepAnimController.forward();
  }

  @override
  void dispose() {
    _stepAnimController.dispose();
    _emailCtrl.dispose();
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _otpFocusNodes) {
      f.dispose();
    }
    _newPasswordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    _resendTimer?.cancel();
    super.dispose();
  }

  void _animateToStep(int step) {
    _stepAnimController.reset();
    setState(() {
      _step = step;
      _errorMessage = null;
    });
    _stepAnimController.forward();
  }

  void _startResendTimer() {
    _resendCountdown = 60;
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCountdown <= 0) {
        timer.cancel();
      } else {
        setState(() => _resendCountdown--);
      }
    });
  }

  String get _otpCode =>
      _otpControllers.map((c) => c.text).join();

  // ── Step 1: Send reset code ──
  Future<void> _handleSendCode() async {
    final email = _emailCtrl.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      setState(() => _errorMessage = 'Enter a valid email address');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    HapticFeedback.mediumImpact();

    final success =
        await ref.read(authProvider.notifier).forgotPassword(email);

    setState(() => _isLoading = false);

    if (success && mounted) {
      _startResendTimer();
      _animateToStep(1);
      // Focus first OTP field
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) _otpFocusNodes[0].requestFocus();
      });
    } else {
      setState(() => _errorMessage = 'Failed to send reset code. Please try again.');
    }
  }

  // ── Step 2: Verify OTP ──
  Future<void> _handleVerifyOTP() async {
    final code = _otpCode;
    if (code.length < 6) {
      setState(() => _errorMessage = 'Enter the full 6-digit code');
      return;
    }

    HapticFeedback.mediumImpact();
    _animateToStep(2);
  }

  // ── Step 3: Reset password ──
  Future<void> _handleReset() async {
    final newPw = _newPasswordCtrl.text;
    final confirmPw = _confirmPasswordCtrl.text;

    if (newPw.length < 8) {
      setState(() => _errorMessage = 'Password must be at least 8 characters');
      return;
    }
    if (newPw != confirmPw) {
      setState(() => _errorMessage = 'Passwords do not match');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    HapticFeedback.mediumImpact();

    final success = await ref.read(authProvider.notifier).resetPassword(
          _emailCtrl.text.trim(),
          _otpCode,
          newPw,
        );

    setState(() => _isLoading = false);

    if (success && mounted) {
      HapticFeedback.heavyImpact();
      _showSuccessAndReturn();
    } else {
      setState(() => _errorMessage = 'Reset failed. Invalid or expired code.');
    }
  }

  void _showSuccessAndReturn() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle_rounded,
                  color: Colors.green, size: 56),
            ),
            const SizedBox(height: 20),
            const Text(
              'Password Reset!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              'Your password has been reset successfully. Please sign in with your new password.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: FilledButton(
                onPressed: () {
                  Navigator.pop(context); // close dialog
                  context.go('/login');
                },
                child: const Text('Back to Login'),
              ),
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

    return AuthGradientBackground(
      showBackButton: true,
      onBack: () {
        if (_step > 0) {
          _animateToStep(_step - 1);
        } else {
          context.pop();
        }
      },
      child: Column(
        children: [
          const SizedBox(height: 20),

          // ── Step Indicator ──
          _buildStepIndicator(isDark),
          const SizedBox(height: 32),

          // ── Animated Step Content ──
          FadeTransition(
            opacity: _fadeIn,
            child: SlideTransition(
              position: _slideIn,
              child: _buildStepContent(theme, isDark),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepIndicator(bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (i) {
        final isActive = i <= _step;
        final isCurrent = i == _step;
        return Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: isCurrent ? 36 : 12,
              height: 12,
              decoration: BoxDecoration(
                color: isActive
                    ? (isDark ? AppColors.primaryDark : AppColors.primary)
                    : (isDark
                        ? Colors.white.withValues(alpha: 0.15)
                        : Colors.grey.shade300),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            if (i < 2) const SizedBox(width: 8),
          ],
        );
      }),
    );
  }

  Widget _buildStepContent(ThemeData theme, bool isDark) {
    switch (_step) {
      case 0:
        return _buildEmailStep(theme, isDark);
      case 1:
        return _buildOTPStep(theme, isDark);
      case 2:
        return _buildNewPasswordStep(theme, isDark);
      default:
        return const SizedBox.shrink();
    }
  }

  // ── Step 1: Email ──
  Widget _buildEmailStep(ThemeData theme, bool isDark) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: (isDark ? AppColors.primaryDark : AppColors.primary)
                .withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.email_outlined,
              size: 48,
              color: isDark ? AppColors.primaryDark : AppColors.primary),
        ),
        const SizedBox(height: 20),
        Text('Forgot Password?',
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Text(
          "Enter your email and we'll send you a 6-digit code to reset your password",
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 28),
        if (_errorMessage != null) _buildErrorBanner(theme, isDark),
        GlassCard(
          child: Column(
            children: [
              TextFormField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'you@example.com',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                onFieldSubmitted: (_) => _handleSendCode(),
              ),
              const SizedBox(height: 24),
              _buildGradientButton(
                label: 'Send Reset Code',
                isLoading: _isLoading,
                onTap: _handleSendCode,
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
      ],
    );
  }

  // ── Step 2: OTP ──
  Widget _buildOTPStep(ThemeData theme, bool isDark) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: (isDark ? AppColors.primaryDark : AppColors.primary)
                .withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.pin_outlined,
              size: 48,
              color: isDark ? AppColors.primaryDark : AppColors.primary),
        ),
        const SizedBox(height: 20),
        Text('Enter Verification Code',
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Text(
          'We sent a 6-digit code to ${_emailCtrl.text}',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 28),
        if (_errorMessage != null) _buildErrorBanner(theme, isDark),
        GlassCard(
          child: Column(
            children: [
              // OTP Input Boxes
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(6, (i) {
                  return SizedBox(
                    width: 44,
                    height: 56,
                    child: TextFormField(
                      controller: _otpControllers[i],
                      focusNode: _otpFocusNodes[i],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        contentPadding: EdgeInsets.zero,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      onChanged: (value) {
                        if (value.isNotEmpty && i < 5) {
                          _otpFocusNodes[i + 1].requestFocus();
                        }
                        if (value.isEmpty && i > 0) {
                          _otpFocusNodes[i - 1].requestFocus();
                        }
                        // Auto-verify when all filled
                        if (_otpCode.length == 6) {
                          _handleVerifyOTP();
                        }
                      },
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),

              // Resend timer
              _resendCountdown > 0
                  ? Text(
                      'Resend code in ${_resendCountdown}s',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    )
                  : TextButton(
                      onPressed: () {
                        _handleSendCode();
                      },
                      child: Text(
                        'Resend Code',
                        style: TextStyle(
                          color: isDark
                              ? AppColors.primaryDark
                              : AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
              const SizedBox(height: 16),
              _buildGradientButton(
                label: 'Verify Code',
                isLoading: _isLoading,
                onTap: _handleVerifyOTP,
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
      ],
    );
  }

  // ── Step 3: New Password ──
  Widget _buildNewPasswordStep(ThemeData theme, bool isDark) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: (isDark ? AppColors.primaryDark : AppColors.primary)
                .withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.lock_reset_rounded,
              size: 48,
              color: isDark ? AppColors.primaryDark : AppColors.primary),
        ),
        const SizedBox(height: 20),
        Text('Create New Password',
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Text(
          'Enter a strong password to secure your account',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 28),
        if (_errorMessage != null) _buildErrorBanner(theme, isDark),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _newPasswordCtrl,
                obscureText: _obscureNew,
                onChanged: (_) => setState(() => _errorMessage = null),
                decoration: InputDecoration(
                  labelText: 'New Password',
                  prefixIcon: const Icon(Icons.lock_outlined),
                  suffixIcon: IconButton(
                    icon: Icon(_obscureNew
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined),
                    onPressed: () =>
                        setState(() => _obscureNew = !_obscureNew),
                  ),
                ),
              ),
              PasswordStrengthIndicator(
                password: _newPasswordCtrl.text,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _confirmPasswordCtrl,
                obscureText: _obscureConfirm,
                onChanged: (_) => setState(() => _errorMessage = null),
                decoration: InputDecoration(
                  labelText: 'Confirm Password',
                  prefixIcon: const Icon(Icons.lock_outlined),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_confirmPasswordCtrl.text.isNotEmpty &&
                          _confirmPasswordCtrl.text == _newPasswordCtrl.text)
                        const Padding(
                          padding: EdgeInsets.only(right: 4),
                          child: Icon(Icons.check_circle_outline,
                              color: Colors.green, size: 20),
                        ),
                      IconButton(
                        icon: Icon(_obscureConfirm
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined),
                        onPressed: () => setState(
                            () => _obscureConfirm = !_obscureConfirm),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildGradientButton(
                label: 'Reset Password',
                isLoading: _isLoading,
                onTap: _handleReset,
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
      ],
    );
  }

  // ── Shared: Error Banner ──
  Widget _buildErrorBanner(ThemeData theme, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: isDark ? 0.15 : 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline_rounded,
              color: Colors.red, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _errorMessage!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.red,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Shared: Gradient Button ──
  Widget _buildGradientButton({
    required String label,
    required bool isLoading,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onTap,
          borderRadius: BorderRadius.circular(14),
          child: Ink(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isLoading
                    ? [Colors.grey, Colors.grey.shade600]
                    : [AppColors.primary, AppColors.secondary],
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: isLoading
                  ? []
                  : [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
            ),
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
