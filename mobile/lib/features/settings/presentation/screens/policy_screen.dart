import 'package:flutter/material.dart';

class PolicyScreen extends StatelessWidget {
  final String type;

  const PolicyScreen({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isPrivacy = type == 'privacy';
    final title = isPrivacy ? 'Privacy Policy' : 'Terms of Service';

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: BackButton(color: theme.colorScheme.onSurface),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w900,
                letterSpacing: -1,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Last Updated: November 2024',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 32),
            if (isPrivacy) ..._buildPrivacyText(theme) else ..._buildTermsText(theme),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildPrivacyText(ThemeData theme) {
    return [
      _header(theme, '1. Introduction'),
      _body(theme, 'Welcome to Quick+. We respect your privacy and are committed to protecting your personal data. This privacy notice will inform you as to how we look after your personal data when you visit our application and tell you about your privacy rights and how the law protects you.'),
      
      _header(theme, '2. The Data We Collect About You'),
      _body(theme, 'Personal data, or personal information, means any information about an individual from which that person can be identified. We may collect, use, store and transfer different kinds of personal data about you which we have grouped together as follows:'),
      _bullet(theme, 'Identity Data including first name, last name, and username.'),
      _bullet(theme, 'Contact Data including email address.'),
      _bullet(theme, 'Technical Data including device telemetry required for hardware verification signatures.'),
      
      _header(theme, '3. Community Telemetry'),
      _body(theme, 'When utilizing the Community Threat Feed, user payloads (such as scanned parameters) are implicitly localized but remain anonymized outside of UUID prefixing to ensure robust mapping while maintaining operational security within the dataset model.'),
    ];
  }

  List<Widget> _buildTermsText(ThemeData theme) {
    return [
      _header(theme, '1. Terms of Access'),
      _body(theme, 'By accessing and utilizing the Quick+ ecosystem, including the mobile frontend and backend APIs, you accept and agree to be bound by the terms and provision of this agreement. Any participation in this service will constitute acceptance of this agreement.'),
      
      _header(theme, '2. Usage Limits & API Throttle'),
      _body(theme, 'All users are subject to the rate limiting parameters actively enforced by our Redis cluster infrastructure via the gateway endpoints. Bypassing these constraints or attempting penetration testing without explicit administrative consent results in an immediate suspension of access keys.'),
      
      _header(theme, '3. Limitation of Liability'),
      _body(theme, 'Quick+ relies extensively on community heuristic voting. As such, the system shall not be liable for incidental, consequential, or punitive damages arising from false positives or false negatives flagged by fellow users across the Threat Array.'),
    ];
  }

  Widget _header(ThemeData theme, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12),
      child: Text(
        text,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w800,
          color: theme.colorScheme.onSurface,
          letterSpacing: -0.3,
        ),
      ),
    );
  }

  Widget _body(ThemeData theme, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          height: 1.6,
        ),
      ),
    );
  }

  Widget _bullet(ThemeData theme, String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: TextStyle(color: theme.colorScheme.primary, fontSize: 16, fontWeight: FontWeight.bold)),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
