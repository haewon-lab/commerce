import 'dart:io';

import 'package:commerce/common/routers/app_router.dart';
import 'package:commerce/common/routers/web_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isAndroid || Platform.isIOS) {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  runApp(
    const ProviderScope(
      child: CommerceApp()
    )
  );
}

class CommerceApp extends ConsumerWidget {
  const CommerceApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (kIsWeb) {
      final webRouter = ref.watch(webRouteProvider);
      return MaterialApp.router(
        routerConfig: webRouter,
      );
    } else {
      final appRouter = ref.watch(appRouteProvider);
      return MaterialApp.router(
        routerConfig: appRouter,
      );
    }
  }
}