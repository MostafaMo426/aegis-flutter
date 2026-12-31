import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app_router.dart';
import 'bootstrap/database_bootstrap.dart';
import 'core/events/event_bus_subscribers.dart';
import 'core/theme/aegis_theme.dart';
import 'core/workmanager/workmanager_registrar.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Isar and WorkManager initializations:
  if (!kIsWeb) {
    await DatabaseBootstrap.initialize();
    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      await WorkManagerRegistrar.initializeAndRegisterAll();
    }
  }

  runApp(const ProviderScope(child: AegisApp()));
}

class AegisApp extends ConsumerWidget {
  const AegisApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Activates the single, app-lifetime event bus subscription --
    // watched (not read) so it's guaranteed constructed exactly once
    // and stays alive for as long as the app does.
    ref.watch(eventBusSubscribersProvider);
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'AEGIS',
      debugShowCheckedModeBanner: false,
      theme: AegisTheme.dark,
      darkTheme: AegisTheme.dark,
      themeMode: ThemeMode.dark,
      routerConfig: router,
    );
  }
}
