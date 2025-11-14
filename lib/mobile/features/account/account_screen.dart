import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountScreen extends ConsumerWidget {
  static const path = '/main/account';

  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userName = 'haewon'; // ref.watch(userProvider).name;
    final userEmail = 'haewon@example.com';

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 프로필
            Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundImage:
                  NetworkImage('https://picsum.photos/200'),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$userName 님',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(userEmail,
                        style:
                        const TextStyle(fontSize: 14, color: Colors.grey)),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    // context.push('/account/edit')
                  },
                  icon: const Icon(Icons.edit, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // 요약
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildQuickItem(Icons.shopping_bag, '주문내역', () {
                  // context.push('/orders');
                }),
                _buildQuickItem(Icons.local_shipping, '배송조회', () {
                  // context.push('/delivery');
                }),
                _buildQuickItem(Icons.card_giftcard, '쿠폰함', () {
                  // context.push('/coupons');
                }),
                _buildQuickItem(Icons.star, '포인트', () {
                  // context.push('/points');
                }),
              ],
            ),
            const SizedBox(height: 32),

            // 메뉴
            const Divider(),
            _buildMenuItem(Icons.history, '최근 본 상품', () {
              // context.push('/recent');
            }),
            _buildMenuItem(Icons.reviews, '내 리뷰', () {
              // context.push('/reviews');
            }),
            const Divider(),
            _buildMenuItem(Icons.settings, '앱 설정', () {
              // context.push('/settings');
            }),
            _buildMenuItem(Icons.support_agent, '고객센터', () {
              // context.push('/support');
            }),
            const Divider(),

            // 로그아웃
            Center(
              child: TextButton.icon(
                onPressed: () {
                  // 로그아웃 로직
                },
                icon: const Icon(
                  Icons.logout,
                  color: Colors.grey
                ),
                label: const Text(
                  '로그아웃',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14)
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickItem(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.grey[200],
            child: Icon(icon, color: Colors.black54),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.black54),
      title: Text(title, style: const TextStyle(fontSize: 14)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }
}