import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/widgets/error_view.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/severity_badge.dart';
import 'alerts_controller.dart';

class AlertsListScreen extends ConsumerWidget {
  const AlertsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alerts = ref.watch(alertsListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Alerts')),
      body: alerts.when(
        loading: () => const LoadingView(),
        error: (error, stack) => ErrorView(message: '$error'),
        data: (alerts) => alerts.isEmpty
            ? const Center(child: Text('No alerts.'))
            : ListView.separated(
                itemCount: alerts.length,
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final alert = alerts[index];
                  return ListTile(
                    leading: SeverityBadge(severity: alert.severity.name),
                    title: Text('${alert.sensorType} · Zone ${alert.zoneId}'),
                    subtitle: Text(alert.createdAt.toLocal().toString()),
                    trailing: Text(alert.status.name),
                    onTap: () => context.go('/alerts/${alert.id}'),
                  );
                },
              ),
      ),
    );
  }
}
