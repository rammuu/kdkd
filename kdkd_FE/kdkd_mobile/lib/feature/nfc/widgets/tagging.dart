import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';

class Tagging extends StatelessWidget {
  const Tagging({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset('assets/svgs/post.svg'),
          Text(
            '용돈 보내기',
            style: AppFonts.headlineLarge.copyWith(
              color: AppColors.white,
            ),
          ),
          SizedBox(
            height: 54,
          ),
          CustomTextField(),
        ],
      ),
    );
  }
}
