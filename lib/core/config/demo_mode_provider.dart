import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_config.dart';

/// Defaults to [AppConfig.demoMode] (a compile-time `--dart-define`), but can
/// be overridden per `ProviderScope` — e.g. in tests that want demo data
/// without relaunching the process with the define set.
final demoModeProvider = Provider<bool>((ref) => AppConfig.demoMode);
