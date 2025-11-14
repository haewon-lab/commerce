import 'package:commerce/common/routers/app_router.dart';
import 'package:commerce/mobile/features/account/account_screen.dart';
import 'package:commerce/mobile/features/favorite/favorite_screen.dart';
import 'package:commerce/mobile/features/main/main_bottom_menu.dart';
import 'package:commerce/mobile/features/main/main_appbar.dart';
import 'package:commerce/mobile/features/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MainScreen extends ConsumerWidget {
  static const path = '/main';

  const MainScreen({super.key, required this.child});

  final Widget child;
  static const tabs = [
    HomeScreen.path,
    FavoriteScreen.path,
    AccountScreen.path
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(currentIndexProvider);
    final pages = [HomeScreen(), FavoriteScreen(), AccountScreen()];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: MainAppbar(currentIndex: currentIndex,),
      body: pages[currentIndex],
      bottomNavigationBar: MainBottomMenu(
        currentIndex: currentIndex,
        onTap: (index) {
          HapticFeedback.mediumImpact();
          ref.read(currentIndexProvider.notifier).state = index;
        },
      ),
    );
  }
}