enum AlertSeverity { normal, warning, critical }

enum AlertStatus { open, acknowledged, resolved }

class Alert {
  const Alert({
    required this.id,
    required this.monitoringPointId,
    required this.slot,
    required this.zoneId,
    required this.sensorType,
    required this.severity,
    required this.status,
    required this.createdAt,
    this.triggerValue,
    this.acknowledgedAt,
    this.acknowledgedBy,
  });

  factory Alert.fromJson(Map<String, dynamic> json) => Alert(
        id: json['id'] as String,
        monitoringPointId: json['monitoringPointId'] as String,
        slot: json['slot'] as int,
        zoneId: json['zoneId'] as String,
        sensorType: json['sensorType'] as String,
        severity: AlertSeverity.values.byName(json['severity'] as String),
        status: AlertStatus.values.byName(json['status'] as String),
        createdAt: DateTime.parse(json['createdAt'] as String),
        triggerValue: (json['triggerValue'] as num?)?.toDouble(),
        acknowledgedAt: json['acknowledgedAt'] != null
            ? DateTime.parse(json['acknowledgedAt'] as String)
            : null,
        acknowledgedBy: json['acknowledgedBy'] as String?,
      );

  final String id;
  final String monitoringPointId;
  final int slot;
  final String zoneId;
  final String sensorType;
  final AlertSeverity severity;
  final AlertStatus status;
  final DateTime createdAt;
  final double? triggerValue;
  final DateTime? acknowledgedAt;
  final String? acknowledgedBy;
}
