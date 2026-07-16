enum ZoneStatus { normal, warning, critical }

class Zone {
  const Zone({
    required this.id,
    required this.facilityId,
    required this.name,
    required this.status,
    required this.employeesInsideCount,
  });

  factory Zone.fromJson(Map<String, dynamic> json) => Zone(
        id: json['id'] as String,
        facilityId: json['facilityId'] as String,
        name: json['name'] as String,
        status: ZoneStatus.values.byName(json['status'] as String),
        employeesInsideCount: json['employeesInsideCount'] as int? ?? 0,
      );

  final String id;
  final String facilityId;
  final String name;
  final ZoneStatus status;
  final int employeesInsideCount;
}
