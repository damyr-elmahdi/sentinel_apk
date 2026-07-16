enum SensorType { temperature, humidity, gas, flame, waterLeak }

class Telemetry {
  const Telemetry({
    required this.monitoringPointId,
    required this.slot,
    required this.zoneId,
    required this.type,
    required this.value,
    required this.timestamp,
    this.offline = false,
  });

  factory Telemetry.fromJson(Map<String, dynamic> json) => Telemetry(
        monitoringPointId: json['monitoringPointId'] as String,
        slot: json['slot'] as int,
        zoneId: json['zoneId'] as String,
        type: SensorType.values.byName(json['type'] as String),
        value: (json['value'] as num).toDouble(),
        timestamp: DateTime.parse(json['timestamp'] as String),
        offline: json['offline'] as bool? ?? false,
      );

  final String monitoringPointId;
  final int slot;
  final String zoneId;
  final SensorType type;
  final double value;
  final DateTime timestamp;
  final bool offline;
}
