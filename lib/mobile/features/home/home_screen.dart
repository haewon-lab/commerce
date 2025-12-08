import 'package:commerce/mobile/features/home/sections/s_home_banner.dart';
import 'package:commerce/mobile/features/home/sections/s_home_category.dart';
import 'package:commerce/mobile/features/home/sections/s_home_recommend_product.dart';
import 'package:commerce/mobile/features/home/sections/s_home_time_sale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerStatefulWidget {
  static const path = '/main/home';

  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      // ref.read(scrollPositionProvider.notifier).state = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        return true;
      },
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                SectionHomeBanner(),
                const SizedBox(height: 24),

                const SizedBox(height: 12),
                SectionHomeCategory(),
                const SizedBox(height: 32),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      '⏰ 타임세일',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold
                      )
                    ),
                    Text(
                      '더보기 >',
                      style: TextStyle(
                        color: Colors.blue
                      )
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SectionHomeTimeSale(),
                const SizedBox(height: 40),

                // 추천상품
                const Text(
                  '🌟 추천 상품',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                  )
                ),
                const SizedBox(height: 12),
                SectionHomeRecommend(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      )
    );
  }
}