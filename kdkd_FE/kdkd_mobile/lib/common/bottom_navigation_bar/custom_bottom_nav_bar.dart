import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      backgroundColor: AppColors.grayBG,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.darkGray,
      selectedIconTheme: const IconThemeData(size: 24),
      unselectedIconTheme: const IconThemeData(size: 24),
      items: const [
        BottomNavigationBarItem(
          activeIcon: _SvgIcon(asset: 'assets/svgs/home_selected.svg'),
          icon: _SvgIcon(asset: 'assets/svgs/home.svg'),
          label: '홈',
        ),
        BottomNavigationBarItem(
          activeIcon: _SvgIcon(asset: 'assets/svgs/wallet_selected.svg'),
          icon: _SvgIcon(asset: 'assets/svgs/wallet.svg'),
          label: '모으기',
        ),
        BottomNavigationBarItem(
          activeIcon: _SvgIcon(asset: 'assets/svgs/mission_selected.svg'),
          icon: _SvgIcon(asset: 'assets/svgs/mission.svg'),
          label: '미션',
        ),
        BottomNavigationBarItem(
          icon: _SvgIcon(asset: 'assets/svgs/parent_avatar.svg'),
          label: '프로필',
        ),
      ],
    );
  }
}

class _SvgIcon extends StatelessWidget {
  final String asset;

  const _SvgIcon({required this.asset});

  @override
  Widget build(BuildContext context) {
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
}
