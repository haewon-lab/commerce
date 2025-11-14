import 'package:commerce/common/routers/app_router.dart';
import 'package:commerce/mobile/features/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class IntroScreen extends ConsumerWidget {
  static const path = '/';

  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(bottomPaddingProvider);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final padding = MediaQuery.of(context).padding.bottom;
      ref.read(bottomPaddingProvider.notifier).state = padding;

      Future.delayed(const Duration(seconds: 3), () {
        if (context.mounted) {
          context.pushReplacement(HomeScreen.path);
        }
      });
    });

    return Scaffold(
      body: Center(
        child: Text("환영합니다. 잠시 후 메인 페이지로 전환됩니다."),
      ),
    );
  }
}