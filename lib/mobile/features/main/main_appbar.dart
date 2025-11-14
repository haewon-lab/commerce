import 'package:commerce/common/constants.dart';
import 'package:flutter/material.dart';

class MainAppbar extends StatelessWidget implements PreferredSizeWidget {
  const MainAppbar({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    return Container(
      margin: EdgeInsets.only(top: statusBarHeight),
      height: kToolbarHeight,
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Text(
            Constants.menus[currentIndex],
            style: TextStyle(
              fontFamily: "RiaSans",
              fontSize: 20,
              fontWeight: FontWeight.w600
            ),
          ),
          const Spacer(),
          InkWell(
            borderRadius: BorderRadius.circular(40),
            onTap: () {
              debugPrint("cart");
            },
            child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Color(0xffF6F6F6),
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: Image.asset("assets/appbar/ic_shopping.png"),
                )
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}