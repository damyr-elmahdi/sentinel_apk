import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/widgets/error_view.dart';
import '../../../shared/widgets/loading_view.dart';
import '../domain/telemetry.dart';
import 'zones_controller.dart';

class ZoneDetailScreen extends ConsumerWidget {
  const ZoneDetailScreen({super.key, required this.zoneId});

  final String zoneId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final telemetry = ref.watch(zoneTelemetryProvider(zoneId));
    final presence = ref.watch(zonePresenceProvider(zoneId));

    return Scaffold(
      appBar: AppBar(title: Text('Zone $zoneId')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Live sensor values', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          telemetry.when(
            loading: () => const LoadingView(),
            error: (error, stack) => ErrorView(message: '$error'),
            data: (readings) => Wrap(
              spacing: 8,
              runSpacing: 8,
              children: readings.map((reading) => _TelemetryChip(reading: reading)).toList(),
            ),
          ),
          const SizedBox(height: 24),
          Text('Employees inside', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          presence.when(
            loading: () => const LoadingView(),
            error: (error, stack) => ErrorView(message: '$error'),
            data: (presence) => presence.isEmpty
                ? const Text('No one currently inside.')
                : Column(
                    children: presence
                        .map((entry) => ListTile(
                              leading: const Icon(Icons.badge_outlined),
                              title: Text(entry.holderName),
                              subtitle: Text('Since ${entry.since.toLocal()}'),
                            ))
                        .toList(),
                  ),
          ),
        ],
      ),
    );
  }
}

class _TelemetryChip extends StatelessWidget {
  const _TelemetryChip({required this.reading});

  final Telemetry reading;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(reading.offline ? Icons.wifi_off : Icons.sensors, size: 18),
      label: Text('${reading.type.name}: ${reading.value.toStringAsFixed(1)}'),
    );
  }
}
