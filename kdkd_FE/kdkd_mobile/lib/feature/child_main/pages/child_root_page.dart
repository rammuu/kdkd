import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/bottom_navigation_bar/custom_bottom_nav_bar.dart';
import 'package:kdkd_mobile/common/modal/custom_bottom_modal.dart';
import 'package:kdkd_mobile/feature/child_collection/pages/child_collection_page.dart';
import 'package:kdkd_mobile/feature/child_main/pages/child_main_page.dart';
import 'package:kdkd_mobile/feature/child_mission/pages/child_mission_page.dart';
import 'package:kdkd_mobile/feature/common/pages/profile_page.dart';

class ChildRootPage extends StatefulWidget {
  const ChildRootPage({super.key});

  @override
  State<ChildRootPage> createState() => _ChildRootPageState();
}

class _ChildRootPageState extends State<ChildRootPage> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _widgetOptions = <Widget>[
    const ChildMainPage(), // 홈
    const ChildCollectionPage(), // 모으기
    const ChildMissionPage(), // 미션
    const ProfilePage(), // 프로필
  ];

  static const List<String> _appBarTitles = [
    '', // 홈
    '모으기 통장',
    '미션천국',
    '마이',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _openBottomSheet(BuildContext context) {
    CustomBottomModal.show(
      context: context,
      confirmText: "등록",
      child: const Text("내용입니다"),
      onConfirm: () => debugPrint("Bottom Confirm"),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        isLogo: _selectedIndex == 0,
        title: _selectedIndex == 0 ? null : _appBarTitles[_selectedIndex],
        actionType: _selectedIndex == 3 ? AppBarActionType.setting : AppBarActionType.notification,
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        children: _widgetOptions,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
