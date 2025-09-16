import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/common/card/custom_card_initial.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

class ParentMainPage extends StatelessWidget {
  const ParentMainPage({super.key});

  //! TODO 계좌 정보 불러오기
  //! 자녀 및 내 계좌

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _RenderText(title: "내 계좌"),
        _RenderCard(
          isParent: true,
        ),
        _RenderText(title: "자녀 계좌"),
        _RenderCard(
          isParent: false,
        ),
      ],
    );
  }
}

class _RenderText extends StatelessWidget {
  const _RenderText({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, left: 36, right: 36),
      child: Text(
        title,
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _RenderCard extends StatelessWidget {
  const _RenderCard({
    super.key,
    required this.isParent,
    this.childId,
    this.card,
  });

  final bool isParent;
  final String? childId;
  final Card? card;

  @override
  Widget build(BuildContext context) {
    void onTap() {
      if (isParent) {
        if (card == null) {
          context.push(AppRoutes.parentMainRegisterAccount);
        } else {
          context.push(AppRoutes.parentMainHistory);
        }
      } else {
        if (card == null) {
          context.push(AppRoutes.parentMainCreateCode);
        } else {
          context.push(AppRoutes.childCollectionDetail);
        }
      }
    }

    return Padding(
      padding: const EdgeInsets.only(top: 16, left: 36, right: 36),
      child: CustomCardInitial(
        onTap: onTap,
      ),
    );
  }
}
