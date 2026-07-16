import 'package:flutter/material.dart';

/// Colored dot for a normal/warning/critical style status. Accepts the
/// enum's `.name` so it works for both `ZoneStatus` and `AlertSeverity`.
class StatusDot extends StatelessWidget {
  const StatusDot({super.key, required this.status, this.size = 12});

  final String status;
  final double size;

  Color _color(BuildContext context) {
    switch (status) {
      case 'critical':
        return Colors.red;
      case 'warning':
        return Colors.amber;
      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: _color(context), shape: BoxShape.circle),
    );
  }
}
