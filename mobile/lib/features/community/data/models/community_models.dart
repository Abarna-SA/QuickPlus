class CommunityReport {
  final String id;
  final String content;
  final String? url;
  final String category;
  final int confirmationCount;
  final int rejectionCount;
  final bool isVerified;
  final bool isPromoted;
  final DateTime createdAt;
  final String? reporterName;
  final String? reporterMaskedUuid;
  final String? userVoted;

  const CommunityReport({
    required this.id,
    required this.content,
    this.url,
    required this.category,
    required this.confirmationCount,
    required this.rejectionCount,
    required this.isVerified,
    required this.isPromoted,
    required this.createdAt,
    this.reporterName,
    this.reporterMaskedUuid,
    this.userVoted,
  });

  factory CommunityReport.fromJson(Map<String, dynamic> json) {
    return CommunityReport(
      id: json['id'] as String,
      content: json['content'] as String,
      url: json['url'] as String?,
      category: json['category'] as String,
      confirmationCount: json['confirmation_count'] as int? ?? 0,
      rejectionCount: json['rejection_count'] as int? ?? 0,
      isVerified: json['is_verified'] as bool? ?? false,
      isPromoted: json['is_promoted'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      reporterName: json['reporter']?['name'] as String?,
      reporterMaskedUuid: json['reporter']?['masked_uuid'] as String?,
      userVoted: json['user_voted'] as String?,
    );
  }
}

class PhishingPattern {
  final String id;
  final String patternValue;
  final String patternType;
  final String patternSource;
  final int confirmationCount;
  final DateTime updatedAt;

  const PhishingPattern({
    required this.id,
    required this.patternValue,
    required this.patternType,
    required this.patternSource,
    required this.confirmationCount,
    required this.updatedAt,
  });

  factory PhishingPattern.fromJson(Map<String, dynamic> json) {
    return PhishingPattern(
      id: json['id'] as String,
      patternValue: json['pattern_value'] as String,
      patternType: json['pattern_type'] as String,
      patternSource: json['pattern_source'] as String,
      confirmationCount: json['confirmation_count'] as int? ?? 0,
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }
}

class CommunityStats {
  final int activePatterns;
  final int totalReports;
  final int verifiedReports;
  final int promotedReports;

  const CommunityStats({
    required this.activePatterns,
    required this.totalReports,
    required this.verifiedReports,
    required this.promotedReports,
  });

  factory CommunityStats.fromJson(Map<String, dynamic> json) {
    return CommunityStats(
      activePatterns: json['active_patterns'] as int? ?? 0,
      totalReports: json['total_reports'] as int? ?? 0,
      verifiedReports: json['verified_reports'] as int? ?? 0,
      promotedReports: json['promoted_reports'] as int? ?? 0,
    );
  }
}
