import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/widgets/error_view.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/status_dot.dart';
import 'zones_controller.dart';

class ZonesListScreen extends ConsumerWidget {
  const ZonesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final zones = ref.watch(zonesListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Zones')),
      body: zones.when(
        loading: () => const LoadingView(),
        error: (error, stack) => ErrorView(message: '$error'),
        data: (zones) => RefreshIndicator(
          onRefresh: () => ref.refresh(zonesListProvider.future),
          child: ListView.separated(
            itemCount: zones.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final zone = zones[index];
              return ListTile(
                leading: StatusDot(status: zone.status.name),
                title: Text(zone.name),
                subtitle: Text('${zone.employeesInsideCount} inside'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/zones/${zone.id}'),
              );
            },
          ),
        ),
      ),
    );
  }
}
