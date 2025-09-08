import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/bottom_navigation_bar/custom_bottom_nav_bar.dart';

class ParentMainPage extends StatelessWidget {
  const ParentMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F8FF),
      appBar: CustomAppBar(
        isLogo: true,
        actionType: AppBarActionType.notification,
      ),
      body: const Center(child: Text('Welcome to the Parent Main Page!')),
      bottomNavigationBar: CustomBottomNavBar(),
    );
  }
}
