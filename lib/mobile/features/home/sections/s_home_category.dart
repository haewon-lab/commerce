import 'package:commerce/mobile/features/home/data/home_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SectionHomeCategory extends ConsumerWidget {
  const SectionHomeCategory({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);

    return SizedBox(
      height: 90, // 아이콘+텍스트 높이
      child: categories.when(
        loading: () => SizedBox.shrink(),
        data: (list) {
          return ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: list.length,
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
                    list[i].name,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              );
            },
          );
        },
        error: (error, stackTrace) {
          debugPrint("error: $error");
        },
      ),
    );
  }
}
