import 'package:flutter/material.dart';

/// Real-time password strength indicator with animated progress bar and criteria chips
class PasswordStrengthIndicator extends StatelessWidget {
  final String password;

  const PasswordStrengthIndicator({super.key, required this.password});

  @override
  Widget build(BuildContext context) {
    final criteria = _getCriteria(password);
    final strength = _getStrength(criteria);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    if (password.isEmpty) return const SizedBox.shrink();

    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),

          // ── Strength Bar ──
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: strength.value),
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOutCubic,
                    builder: (_, value, __) => LinearProgressIndicator(
                      value: value,
                      minHeight: 6,
                      backgroundColor: isDark
                          ? Colors.white.withValues(alpha: 0.1)
                          : Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation(strength.color),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  strength.label,
                  key: ValueKey(strength.label),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: strength.color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // ── Criteria Chips ──
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: criteria.map((c) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: c.met
                      ? Colors.green.withValues(alpha: isDark ? 0.2 : 0.1)
                      : (isDark
                          ? Colors.white.withValues(alpha: 0.05)
                          : Colors.grey.shade100),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: c.met
                        ? Colors.green.withValues(alpha: 0.4)
                        : (isDark
                            ? Colors.white.withValues(alpha: 0.1)
                            : Colors.grey.shade300),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      transitionBuilder: (child, animation) =>
                          ScaleTransition(scale: animation, child: child),
                      child: Icon(
                        c.met
                            ? Icons.check_circle_rounded
                            : Icons.circle_outlined,
                        key: ValueKey(c.met),
                        size: 14,
                        color: c.met
                            ? Colors.green
                            : (isDark ? Colors.white54 : Colors.grey),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      c.label,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: c.met
                            ? Colors.green
                            : (isDark ? Colors.white54 : Colors.grey.shade600),
                        fontWeight: c.met ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  List<_Criterion> _getCriteria(String pw) {
    return [
      _Criterion('8+ chars', pw.length >= 8),
      _Criterion('Uppercase', pw.contains(RegExp(r'[A-Z]'))),
      _Criterion('Lowercase', pw.contains(RegExp(r'[a-z]'))),
      _Criterion('Number', pw.contains(RegExp(r'[0-9]'))),
      _Criterion('Special', pw.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))),
    ];
  }

  _Strength _getStrength(List<_Criterion> criteria) {
    final met = criteria.where((c) => c.met).length;
    if (met <= 1) return _Strength('Weak', 0.2, Colors.red);
    if (met == 2) return _Strength('Fair', 0.4, Colors.orange);
    if (met == 3) return _Strength('Good', 0.6, Colors.amber.shade700);
    if (met == 4) return _Strength('Strong', 0.8, Colors.green);
    return _Strength('Excellent', 1.0, Colors.green.shade700);
  }
}

class _Criterion {
  final String label;
  final bool met;
  _Criterion(this.label, this.met);
}

class _Strength {
  final String label;
  final double value;
  final Color color;
  _Strength(this.label, this.value, this.color);
}
