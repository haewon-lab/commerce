
import 'package:commerce/web/features/home/home_screen.dart';
import 'package:commerce/web/features/intro/intro_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final webRouteProvider = Provider<GoRouter>((ref) {
  return GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: IntroScreen.path,
          builder: (context, state) => IntroScreen(),
        ),
        GoRoute(
          path: HomeScreen.path,
          builder: (context, state) => HomeScreen(),
        )
      ]
  );
});