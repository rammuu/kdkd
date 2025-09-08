import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  Widget _svgIcon(BuildContext context, String asset) {
    final color = IconTheme.of(context).color;

    return SizedBox(
      width: 24,
      height: 24,
      child: SvgPicture.asset(
        asset,
        colorFilter: color != null
            ? ColorFilter.mode(color, BlendMode.srcIn)
            : null,
        alignment: Alignment.center,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: AppColors.grayBG,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
      selectedIconTheme: const IconThemeData(size: 24),
      unselectedIconTheme: const IconThemeData(size: 24),
      items: [
        BottomNavigationBarItem(
          icon: _svgIcon(context, 'assets/svgs/home.svg'),
          label: '홈',
        ),
        BottomNavigationBarItem(
          icon: _svgIcon(context, 'assets/svgs/wallet.svg'),
          label: '모으기',
        ),
        BottomNavigationBarItem(
          icon: _svgIcon(context, 'assets/svgs/mission.svg'),
          label: '미션',
        ),
        BottomNavigationBarItem(
          icon: _svgIcon(context, 'assets/svgs/parent_avatar.svg'),
          label: '프로필',
        ),
      ],
    );
  }
}
