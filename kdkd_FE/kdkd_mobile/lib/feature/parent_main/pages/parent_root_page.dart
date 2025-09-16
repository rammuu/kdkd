import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/bottom_navigation_bar/custom_bottom_nav_bar.dart';
import 'package:kdkd_mobile/common/modal/custom_bottom_modal.dart';
import 'package:kdkd_mobile/feature/common/pages/profile_page.dart';
import 'package:kdkd_mobile/feature/parent_collection/pages/parent_collection_page.dart';
import 'package:kdkd_mobile/feature/parent_main/pages/parent_main_page.dart';
import 'package:kdkd_mobile/feature/parent_mission/pages/parent_mission_page.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

class ParentRootPage extends StatefulWidget {
  const ParentRootPage({super.key});

  @override
  State<ParentRootPage> createState() => _ParentRootPageState();
}

class _ParentRootPageState extends State<ParentRootPage> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _widgetOptions = <Widget>[
    const ParentMainPage(), // 홈
    const ParentCollectionPage(), // 모으기
    const ParentMissionPage(), // 미션
    const ProfilePage(), // 프로필
  ];

  static const List<String> _appBarTitles = [
    '', // 홈
    '모으기 통장',
    '미션천국',
    '마이',
  ];

  void _onItemTapped(int index) {
    if (index == 2) {
      // NFC는 풀 푸시, index는 그대로 유지
      context.push(AppRoutes.nfc);
      return;
    }

    setState(() {
      _selectedIndex = index;
    });

    _pageController.animateToPage(
      index > 2 ? index - 1 : index, // NFC 제외 인덱스 매핑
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
    int pageIndex = _selectedIndex > 2 ? _selectedIndex - 1 : _selectedIndex;

    return Scaffold(
      appBar: CustomAppBar(
        isLogo: _selectedIndex == 0,
        title: (_selectedIndex == 0 || _selectedIndex == 2) ? null : _appBarTitles[pageIndex],
        actionType: _selectedIndex == 4 ? AppBarActionType.setting : AppBarActionType.notification,
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (pageIndex) {
          int navIndex = pageIndex >= 2 ? pageIndex + 1 : pageIndex;
          setState(() {
            _selectedIndex = navIndex;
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
