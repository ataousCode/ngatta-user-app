import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await dotenv.load(fileName: ".env");
  MapboxOptions.setAccessToken(dotenv.env['NEXT_PUBLIC_MAPBOX_TOKEN']!);
  
  runApp(
    const ProviderScope(
      child: NgattaApp(),
    ),
  );
}

class NgattaApp extends ConsumerWidget {
  const NgattaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Ngatta',
      debugShowCheckedModeBanner: false,
      theme: NgattaTheme.light,
      routerConfig: router,
    );
  }
}
