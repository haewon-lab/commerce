import 'package:commerce/common/constants.dart';
import 'package:commerce/common/routers/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MainBottomMenu extends ConsumerStatefulWidget {
  const MainBottomMenu({
    super.key,
    required this.currentIndex,
    required this.onTap
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  ConsumerState<MainBottomMenu> createState() => _MainBottomMenuState();
}

class _MainBottomMenuState extends ConsumerState<MainBottomMenu> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(
      length: Constants.menus.length,
      vsync: this
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = ref.watch(bottomPaddingProvider);

    return Container(
      margin: EdgeInsets.only(bottom: bottomPadding),
      height: kBottomNavigationBarHeight,
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Color(0xFFECECEC),
            width: 1
          )
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        )
      ),
      child: TabBar(
        controller: _tabController,
        padding: EdgeInsets.zero,
        onTap: widget.onTap,
        indicatorColor: Colors.transparent,
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        labelPadding: EdgeInsets.zero,
        tabs: List.generate(
          Constants.menus.length,
              (index) {
            return Tab(
              icon: _getIcon(index),
              child: _getLabel(index),
            );
          },
        ),
      ),
    );
  }

  Widget _getIcon(int index) {
    if (index == 1) {
      if (widget.currentIndex == index) {
        return Image.asset(
          "assets/bottom/ic_favorite.png",
          width: 20,
          height: 20,
          fit: BoxFit.contain,
        );
      } else {
        return Image.asset(
          "assets/bottom/ic_favorite_outline.png",
          width: 20,
          height: 20,
          fit: BoxFit.contain,
          color: Colors.grey,
        );
      }
    } else if (index == 2) {
      if (widget.currentIndex == index) {
        return Image.asset(
          "assets/bottom/ic_account.png",
          width: 20,
          height: 20,
          fit: BoxFit.contain,
        );
      } else {
        return Image.asset(
          "assets/bottom/ic_account_outline.png",
          width: 20,
          height: 20,
          fit: BoxFit.contain,
          color: Colors.grey,
        );
      }
    } else {
      if (widget.currentIndex == index) {
        return Image.asset(
          "assets/bottom/ic_home.png",
          width: 20,
          height: 20,
          fit: BoxFit.contain,
        );
      } else {
        return Image.asset(
          "assets/bottom/ic_home_outline.png",
          width: 20,
          height: 20,
          fit: BoxFit.contain,
          color: Colors.grey,
        );
      }
    }
  }

  Text _getLabel(int index) {
    final styleUnSelected = TextStyle(
      fontSize: 12,
      fontFamily: "SpoqaHanSans",
      fontWeight: FontWeight.w400,
      color: Colors.grey
    );

    final styleSelected = TextStyle(
      fontSize: 12,
      fontFamily: "SpoqaHanSans",
      fontWeight: FontWeight.w400,
      color: Color(0xFF0F0F0F)
    );

    return Text(
      Constants.menus[index],
      style: widget.currentIndex == index ? styleSelected : styleUnSelected,
    );
  }
}