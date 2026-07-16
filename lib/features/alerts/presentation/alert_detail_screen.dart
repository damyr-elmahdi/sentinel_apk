import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/widgets/error_view.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/severity_badge.dart';
import '../domain/alert.dart';
import 'alerts_controller.dart';

class AlertDetailScreen extends ConsumerWidget {
  const AlertDetailScreen({super.key, required this.alertId});

  final String alertId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alerts = ref.watch(alertsListProvider);
    final actionState = ref.watch(alertActionsControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Alert')),
      body: alerts.when(
        loading: () => const LoadingView(),
        error: (error, stack) => ErrorView(message: '$error'),
        data: (alerts) {
          final matches = alerts.where((a) => a.id == alertId);
          if (matches.isEmpty) return const Center(child: Text('Alert not found.'));
          final alert = matches.first;
          return _AlertDetail(alert: alert, actionState: actionState);
        },
      ),
    );
  }
}

class _AlertDetail extends ConsumerWidget {
  const _AlertDetail({required this.alert, required this.actionState});

  final Alert alert;
  final AsyncValue<void> actionState;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBusy = actionState.isLoading;
    final canAct = alert.status != AlertStatus.resolved;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SeverityBadge(severity: alert.severity.name),
        const SizedBox(height: 16),
        Text('Sensor', style: Theme.of(context).textTheme.labelMedium),
        Text(alert.sensorType, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        Text('Zone', style: Theme.of(context).textTheme.labelMedium),
        Text(alert.zoneId, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        Text('Raised at', style: Theme.of(context).textTheme.labelMedium),
        Text(alert.createdAt.toLocal().toString()),
        if (alert.triggerValue != null) ...[
          const SizedBox(height: 12),
          Text('Trigger value', style: Theme.of(context).textTheme.labelMedium),
          Text(alert.triggerValue!.toStringAsFixed(2)),
        ],
        const SizedBox(height: 24),
        if (canAct)
          Row(
            children: [
              if (alert.status == AlertStatus.open)
                Expanded(
                  child: OutlinedButton(
                    onPressed:
                        isBusy ? null : () => ref.read(alertActionsControllerProvider.notifier).acknowledge(alert.id),
                    child: const Text('Acknowledge'),
                  ),
                ),
              if (alert.status == AlertStatus.open) const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed:
                      isBusy ? null : () => ref.read(alertActionsControllerProvider.notifier).resolve(alert.id),
                  child: const Text('Resolve'),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
