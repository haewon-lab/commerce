import 'package:commerce/mobile/features/account/account_screen.dart';
import 'package:commerce/mobile/features/favorite/favorite_screen.dart';
import 'package:commerce/mobile/features/home/home_screen.dart';
import 'package:commerce/mobile/features/intro/intro_screen.dart';
import 'package:commerce/mobile/features/main/main_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final appRouteProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: IntroScreen.path,
        builder: (context, state) => IntroScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MainScreen(child: child,);
        },
        routes: [
          GoRoute(
            path: HomeScreen.path,
            builder: (context, state) => HomeScreen(),
          ),
          GoRoute(
            path: FavoriteScreen.path,
            builder: (context, state) => FavoriteScreen(),
          ),
          GoRoute(
            path: AccountScreen.path,
            builder: (context, state) => AccountScreen(),
          )
        ],
      ),
    ]
  );
});

final currentIndexProvider = StateProvider<int>((ref) => 0);
final bottomPaddingProvider = StateProvider<double>((ref) => 0.0);