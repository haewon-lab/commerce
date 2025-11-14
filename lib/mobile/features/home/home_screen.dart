import 'package:commerce/mobile/features/main/main_bottom_menu.dart';
import 'package:commerce/mobile/features/main/main_appbar.dart';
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
                Text(
                  "안녕하세요, 고객님 👋",
                  style: TextStyle(
                      fontSize: 22,
                      fontFamily: "NotoSerif",
                      fontWeight: FontWeight.w600
                  ),
                ),
                SizedBox(height: 16,),
                SizedBox(
                  height: 180,
                  child: PageView(
                    children: List.generate(
                      3,
                          (i) => Container(
                        margin: const EdgeInsets.only(right: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.blue[(i + 1) * 200],
                        ),
                        child: Center(
                          child: Text('배너 ${i + 1}',
                              style: const TextStyle(color: Colors.white, fontSize: 20)),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // 카테고리
                const SizedBox(height: 12),
                SizedBox(
                  height: 90, // 아이콘+텍스트 높이
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 7,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (_, i) {
                      return Column(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.category, size: 28),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "카테고리 $i",
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      );
                    },
                  )
                ),
                const SizedBox(height: 32),

                // 타임세일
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
                SizedBox(
                  height: 200,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (_, i) => Container(
                      width: 140,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(child: Text('상품 ${i + 1}')),
                    ),
                  ),
                ),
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
                GridView.builder(
                  itemCount: 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.75,
                  ),
                  itemBuilder: (_, i) => Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(child: Text('추천 ${i + 1}')),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      )
    );
  }
}