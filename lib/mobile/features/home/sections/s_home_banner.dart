import 'package:flutter/material.dart';

class SectionHomeBanner extends StatelessWidget {
  SectionHomeBanner({super.key});

  final _bannerList = ['assets/banner/event1.png'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 550,
      child: PageView(
        children: List.generate(
          _bannerList.length,
              (i) => Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image(
              image: AssetImage(_bannerList[i]),
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
