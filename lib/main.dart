import 'dart:io';

import 'package:commerce/common/routers/app_router.dart';
import 'package:commerce/common/routers/web_router.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isAndroid || Platform.isIOS) {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  await dotenv.load(fileName: ".env");

  if (kIsWeb) {
    await Firebase.initializeApp(
      options: FirebaseOptions(
        apiKey: dotenv.env['FIREBASE_API_KEY']!,
        appId: dotenv.env['FIREBASE_APP_ID']!,
        projectId: dotenv.env['FIREBASE_PROJECT_ID']!,
        messagingSenderId: dotenv.env['FIREBASE_SENDER_ID']!,
        authDomain: dotenv.env['FIREBASE_AUTH_DOMAIN']!,
        storageBucket: dotenv.env['FIREBASE_STORAGE_BUCKET']!,
      ),
    );
  } else {
    await Firebase.initializeApp();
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