import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class ParentMainPage extends StatelessWidget {
  const ParentMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _RenderText(title: "내 계좌"),
        GestureDetector(
          onTap: () {
            // ! TODO 계좌가 없을 경우에만 등록 페이지로 이동
            context.push('');
          },
          child: _RenderCard(),
        ),
        _RenderText(title: "자녀 계좌"),
        _RenderCard(),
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
      child: Text(title,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
    );
  }
}

// ! TODO 카드 컴포넌트 생성 시 변경
class _RenderCard extends StatelessWidget {
  const _RenderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, left: 36, right: 36),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Container(
          decoration: BoxDecoration(
              color: AppColors.violet, borderRadius: BorderRadius.circular(16)),
          // ! Add Button 추가
          child: Center(),
        ),
      ),
    );
  }
}
