import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoriteScreen extends ConsumerWidget {
  static const path = '/main/favorite';

  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _buildEmptyView(context);
  }

  // 좋아요 상품이 없을 경우
  Widget _buildEmptyView(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('마음에 드는 상품을 담아보세요 💕',
                style: TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {

              },
              child: const Text('상품 보러 가기'),
            )
          ],
        ),
      ),
    );
  }

  // 좋아요 상품이 있는 경우
  // Widget _buildWishlistGrid(
  //     BuildContext context, List<Product> wishlist, WidgetRef ref) {
  //   return Padding(
  //     padding: const EdgeInsets.all(16.0),
  //     child: GridView.builder(
  //       itemCount: wishlist.length,
  //       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //         crossAxisCount: 2,
  //         crossAxisSpacing: 12,
  //         mainAxisSpacing: 12,
  //         childAspectRatio: 0.7,
  //       ),
  //       itemBuilder: (_, i) {
  //         final item = wishlist[i];
  //         return GestureDetector(
  //           onTap: () {
  //             // 상품 상세로 이동
  //             // context.push('/product/${item.name}');
  //           },
  //           child: Stack(
  //             children: [
  //               Container(
  //                 decoration: BoxDecoration(
  //                   borderRadius: BorderRadius.circular(8),
  //                   color: Colors.grey[100],
  //                   image: DecorationImage(
  //                     image: NetworkImage(item.image),
  //                     fit: BoxFit.cover,
  //                   ),
  //                 ),
  //               ),
  //               Positioned(
  //                 top: 8,
  //                 right: 8,
  //                 child: GestureDetector(
  //                   onTap: () {
  //                   },
  //                   child: const Icon(Icons.favorite, color: Colors.red),
  //                 ),
  //               ),
  //               Positioned(
  //                 bottom: 0,
  //                 left: 0,
  //                 right: 0,
  //                 child: Container(
  //                   padding: const EdgeInsets.all(8),
  //                   color: Colors.white.withValues(alpha: 0.8),
  //                   child: Column(
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     children: [
  //                       Text(item.name,
  //                           style: const TextStyle(
  //                               fontSize: 14, fontWeight: FontWeight.w500)),
  //                       Text('${item.price}원',
  //                           style: const TextStyle(
  //                               fontSize: 13, color: Colors.grey)),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }
}