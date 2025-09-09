import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/bottom_navigation_bar/custom_bottom_nav_bar.dart';
<<<<<<< HEAD:kdkd_FE/kdkd_mobile/lib/feature/parent/pages/parent_root_page.dart
import 'package:kdkd_mobile/common/button/custom_button_add.dart';
import 'package:kdkd_mobile/common/modal/custom_bottom_modal.dart';
import 'package:kdkd_mobile/feature/parent/pages/parent_main_page.dart';
=======
import 'package:kdkd_mobile/feature/parent_main/pages/parent_main_page.dart';
>>>>>>> dev:kdkd_FE/kdkd_mobile/lib/feature/parent_main/pages/parent_root_page.dart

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
    const Center(child: Text('Wallet Page')), // 모으기
    const Center(child: Text('Mission Page')), // 미션
    const Center(child: Text('Profile Page')), // 프로필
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
      floatingActionButton: _selectedIndex == 1
          ? CustomButtonAdd(onPressed: () => _openBottomSheet(context))
          : null,
    );
  }
}
