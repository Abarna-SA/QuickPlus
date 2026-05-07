/// Scan data models — plain Dart (no codegen)

class ScanRequest {
  final String content;
  final String source;

  const ScanRequest({required this.content, this.source = 'MANUAL'});

  Map<String, dynamic> toJson() => {'content': content, 'source': source};
}

class ScanResult {
  final String id;
  final String content;
  final String verdict;
  final double confidence;
  final String scanTier;
  final List<Indicator> indicators;
  final DateTime scannedAt;

  const ScanResult({
    required this.id,
    required this.content,
    required this.verdict,
    required this.confidence,
    required this.scanTier,
    required this.indicators,
    required this.scannedAt,
  });

  factory ScanResult.fromJson(Map<String, dynamic> json) {
    return ScanResult(
      id: json['id']?.toString() ?? '',
      content: json['content']?.toString() ?? '',
      verdict: json['verdict']?.toString() ?? 'UNKNOWN',
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
      scanTier: (json['tier'] ?? json['scan_tier'])?.toString() ?? 'UNKNOWN',
      indicators: (json['indicators'] as List<dynamic>?)
              ?.map((e) => Indicator.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      scannedAt: json['scanned_at'] != null 
          ? DateTime.tryParse(json['scanned_at'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'content': content,
        'verdict': verdict,
        'confidence': confidence,
        'scan_tier': scanTier,
        'indicators': indicators.map((e) => e.toJson()).toList(),
        'scanned_at': scannedAt.toIso8601String(),
      };
}

class Indicator {
  final String type;
  final String description;
  final double weight;
  final String severity;

  const Indicator({
    required this.type,
    required this.description,
    this.weight = 0.0,
    this.severity = 'UNKNOWN',
  });

  static double _severityToWeight(String? severity) {
    switch (severity?.toUpperCase()) {
      case 'CRITICAL': return 0.95;
      case 'HIGH': return 0.85;
      case 'MEDIUM': return 0.50;
      case 'LOW': return 0.15;
      default: return 0.0;
    }
  }

  factory Indicator.fromJson(Map<String, dynamic> json) {
    return Indicator(
      type: json['type']?.toString() ?? 'UNKNOWN',
      description: json['description']?.toString() ?? 'Unknown indicator',
      weight: (json['weight'] as num?)?.toDouble() ?? _severityToWeight(json['severity']?.toString()),
      severity: json['severity']?.toString() ?? 'UNKNOWN',
    );
  }

  Map<String, dynamic> toJson() => {
        'type': type,
        'description': description,
        'weight': weight,
        'severity': severity,
      };
}

class ScanHistory {
  final List<ScanResult> scans;
  final int total;
  final int page;
  final int pageSize;

  const ScanHistory({
    required this.scans,
    required this.total,
    required this.page,
    required this.pageSize,
  });

  factory ScanHistory.fromJson(Map<String, dynamic> json) {
    final meta = json['meta'] as Map<String, dynamic>? ?? {};
    return ScanHistory(
      scans: (json['data'] as List<dynamic>?)
          ?.map((e) => ScanResult.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
      total: meta['total'] as int? ?? 0,
      page: meta['page'] as int? ?? 1,
      pageSize: meta['per_page'] as int? ?? 20,
    );
  }
}
