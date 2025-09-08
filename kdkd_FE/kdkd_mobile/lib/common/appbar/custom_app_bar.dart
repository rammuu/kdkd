import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

enum AppBarActionType { notification, settings }

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.title,
    this.isLogo = false,
    this.actionType = AppBarActionType.notification,
    this.centerTitle = true,
  });

  final String? title;
  final bool isLogo;
  final AppBarActionType? actionType;
  final bool centerTitle;

  // title (키득키득)
  // actions ( 알림, 설정 )
  // leading ( 뒤로가기 )
  // centerTitle: true

  @override
  Widget build(BuildContext context) {
    Widget appBarTitle = isLogo
        ? Text(
            "키득키득",
            style: TextStyle(
              fontFamily: "Chab",
              fontSize: 24,
              fontWeight: FontWeight.w500,
            ),
          )
        : Text(
            title ?? '',
            style: TextStyle(
              fontFamily: "Pretendard",
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          );

    List<Widget>? appBarActions = [];

    switch (actionType) {
      case AppBarActionType.notification:
        appBarActions.add(
          IconButton(
            icon: SvgPicture.asset(
              'assets/svgs/notification.svg',
              width: 24,
              height: 24,
            ),
            onPressed: () {
              // !TODO 알림 페이지로 이동
            },
          ),
        );
        break;
      case AppBarActionType.settings:
        appBarActions.add(
          IconButton(
            icon: SvgPicture.asset(
              'assets/svgs/settings.svg',
              width: 24,
              height: 24,
            ),
            onPressed: () {
              // !TODO 세팅 페이지로 이동
            },
          ),
        );
        break;
      default:
        appBarActions = null;
    }

    return AppBar(
      centerTitle: centerTitle,
      title: appBarTitle,
      actions: appBarActions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
